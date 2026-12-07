# Launches an Uno Desktop (Skia, Windows) app, runs a steps script against it, and saves window screenshots.
#   pwsh -NoProfile -File drive-desktop.ps1 -Exe <app.exe> -OutDir <shots dir> -Steps <steps.ps1>
# The steps script is dot-sourced and may call:
#   Shot <name>          window screenshot to <OutDir>/<name>.png
#   Click-Id <id>        real mouse click on the element with that AutomationId (use for Chips and selection:
#                        UIA Toggle flips IsChecked but bypasses ItemsRepeaterExtensions selection)
#   Invoke-Id <id>       UIA Invoke (buttons), or Toggle when there is no Invoke
#   Enabled-Id <id>      prints whether the element is enabled (a hung async command stays disabled)
#   Resize-Window <w> <h>
# Wait with Start-Sleep between steps; make the fake service slow enough to catch loading states.
param([Parameter(Mandatory)][string]$Exe, [Parameter(Mandatory)][string]$OutDir, [Parameter(Mandatory)][string]$Steps)

Add-Type -AssemblyName System.Drawing, UIAutomationClient, UIAutomationTypes
Add-Type @"
using System; using System.Runtime.InteropServices;
public static class W {
  [StructLayout(LayoutKind.Sequential)] public struct R { public int L, T, Rt, B; }
  [StructLayout(LayoutKind.Sequential)] public struct P { public int X, Y; }
  public delegate bool EP(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out R r);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  [DllImport("user32.dll")] public static extern bool EnumWindows(EP cb, IntPtr l);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern bool GetCursorPos(out P p);
  [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, UIntPtr e);
  [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h, int x, int y, int w, int hh, bool r);
  public static IntPtr Find(uint pid) {
    IntPtr found = IntPtr.Zero;
    EnumWindows((h, l) => { uint p; GetWindowThreadProcessId(h, out p);
      if (p == pid && IsWindowVisible(h)) { R r; GetWindowRect(h, out r); if (r.Rt - r.L > 200) { found = h; return false; } }
      return true; }, IntPtr.Zero);
    return found; }
}
"@
[W]::SetProcessDPIAware() | Out-Null
New-Item -ItemType Directory -Force $OutDir | Out-Null

$psi = [System.Diagnostics.ProcessStartInfo]::new($Exe)
$psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.UseShellExecute = $false
$psi.WorkingDirectory = Split-Path $Exe
$p = [System.Diagnostics.Process]::Start($psi)
$out = $p.StandardOutput.ReadToEndAsync(); $err = $p.StandardError.ReadToEndAsync()

function Get-Window { [W]::Find([uint32]$p.Id) }
function Find-Id($id) {
  $root = [System.Windows.Automation.AutomationElement]::FromHandle((Get-Window))
  $c = [System.Windows.Automation.PropertyCondition]::new([System.Windows.Automation.AutomationElement]::AutomationIdProperty, $id)
  $root.FindFirst([System.Windows.Automation.TreeScope]::Descendants, $c)
}
function Shot($name) {
  $h = Get-Window; if ($h -eq [IntPtr]::Zero) { "no window for $name"; return }
  [W]::SetForegroundWindow($h) | Out-Null; Start-Sleep -Milliseconds 300
  $r = [W+R]::new(); [W]::GetWindowRect($h, [ref]$r) | Out-Null
  $bmp = [System.Drawing.Bitmap]::new($r.Rt - $r.L, $r.B - $r.T); $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.CopyFromScreen($r.L, $r.T, 0, 0, $bmp.Size); $bmp.Save((Join-Path $OutDir "$name.png")); "shot $name"
}
function Invoke-Id($id) {
  $e = Find-Id $id; if (-not $e) { "UIA: $id not found"; return }
  $pat = $null
  if ($e.TryGetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern, [ref]$pat)) { $pat.Invoke(); "invoked $id"; return }
  if ($e.TryGetCurrentPattern([System.Windows.Automation.TogglePattern]::Pattern, [ref]$pat)) { $pat.Toggle(); "toggled $id"; return }
  "UIA: $id has no invoke/toggle pattern"
}
function Click-Id($id) {
  [W]::SetForegroundWindow((Get-Window)) | Out-Null; Start-Sleep -Milliseconds 200
  $e = Find-Id $id; if (-not $e) { "UIA: $id not found"; return }
  $r = $e.Current.BoundingRectangle; $old = [W+P]::new(); [W]::GetCursorPos([ref]$old) | Out-Null
  [W]::SetCursorPos([int]($r.X + $r.Width / 2), [int]($r.Y + $r.Height / 2)) | Out-Null; Start-Sleep -Milliseconds 100
  [W]::mouse_event(2, 0, 0, 0, [UIntPtr]::Zero); [W]::mouse_event(4, 0, 0, 0, [UIntPtr]::Zero); Start-Sleep -Milliseconds 100
  [W]::SetCursorPos($old.X, $old.Y) | Out-Null; "clicked $id"
}
function Enabled-Id($id) { $e = Find-Id $id; if ($e) { "$id enabled=$($e.Current.IsEnabled)" } else { "UIA: $id not found" } }
function Resize-Window($w, $h) {
  $hw = Get-Window; $r = [W+R]::new(); [W]::GetWindowRect($hw, [ref]$r) | Out-Null
  [W]::MoveWindow($hw, $r.L, $r.T, $w, $h, $true) | Out-Null; Start-Sleep -Milliseconds 1000
}

$deadline = (Get-Date).AddSeconds(30)
while ((Get-Window) -eq [IntPtr]::Zero -and (Get-Date) -lt $deadline) { Start-Sleep -Milliseconds 200 }
try { . $Steps }
finally {
  if (-not $p.HasExited) { $p.Kill() } else { "app exited by itself: code $($p.ExitCode)" }
  $p.WaitForExit()
  "--- app output lines matching error/exception (stdout and stderr)"
  ($out.Result + "`n" + $err.Result) -split "`n" | Select-String -Pattern 'rror|xception|fail' | Select-Object -First 20
}

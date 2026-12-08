---
uid: Uno.PlatformStudio.Plugin.Hooks
---

# Hot Reload hooks

An agent that edits a running Uno Platform app tends to rebuild and restart it after every change, to be safe. That costs a build each time and loses the app's state. With [Hot Reload](xref:Uno.Platform.Studio.HotReload.Overview), the running app applies an edit to a `.xaml` or `.cs` file within seconds.

The plugin ships two hooks that keep the agent on Hot Reload.

## Which agents run them

| Agent | Hooks |
|---|---|
| Claude Code | Yes. The hooks are written for Claude Code, and this page describes them there. |
| GitHub Copilot CLI | No effect. Recent versions run both scripts, but the agent does not receive what they print: it was dropped in a session of version 1.0.123. |
| GitHub Copilot in VS Code | Not confirmed. It can run the hooks of an enabled plugin, depending on its version and settings; whether the agent receives what they print has not been checked. |
| OpenAI Codex CLI | In part. Codex runs a plugin's hooks only once you trust them. The agent then receives the `SessionStart` note; the `PostToolUse` hook has no effect. Checked in version 0.158.0. |
| Agents without plugin support | No. |

Where the hooks do not run or have no effect, the skills carry the same rule as text. The rest of this page describes the hooks in Claude Code.

## What the hooks do

| Hook | Runs | What it tells the agent |
|---|---|---|
| `SessionStart` | When a session starts or resumes, after `/clear`, and after a compaction | In an Uno Platform app project: a running app is edited through Hot Reload, not rebuilt, and to look for a running app before the first build. In any other folder it prints nothing. |
| `PostToolUse` | After the agent edits or writes a `.xaml` or `.cs` file | Whether the running app applied the edit. The agent then checks the change in the app, fixes the compile errors the hook reports, or restarts the app when the edit cannot be applied while it runs. |

The `SessionStart` hook treats a folder as an Uno Platform app project when its `global.json` names `Uno.Sdk`, or when a `.csproj` in the session folder, or up to two folders below it, uses the `Uno.Sdk` project SDK.

The `PostToolUse` hook asks the [Dev Server](xref:Uno.DevServer) for the Hot Reload status of the edited file, with `uno-devserver app hot-reload-status`. It never starts a Dev Server or an app.

| Situation | Result |
|---|---|
| The app is running and applied the edit | The agent is told the edit is live and checks it in the app. |
| The edit does not compile | The agent gets the compiler diagnostics and fixes them. |
| The edit cannot be applied to a running app (a rude edit), or the Dev Server reports an internal error | The agent finishes the related edits, then restarts the app once. |
| No app is connected yet | Nothing is printed. |
| The `uno-devserver` tool is not on the `PATH`, or no `.sln` or `.slnx` is found above the edited file | The agent gets a reminder that Hot Reload applies the edit. |

## Requirements

- **A POSIX `sh` on the `PATH`**, in every agent that runs the hooks, GitHub Copilot CLI included. Both are `sh` scripts that use `sed`, `grep` and `find`. On Windows, Git for Windows provides them.
- **The `uno-devserver` tool**, for the status of each edit. Without it the `PostToolUse` hook only reminds the agent. See [Driving the app from a shell](xref:Uno.Features.DevServerAppCommands).

To use a `uno-devserver` that is not on the `PATH`, set the `UNO_DEVSERVER_CLI` environment variable to its path.

## Turn the hooks off

In Claude Code, to turn them off without uninstalling the plugin, set this in your settings:

```json
{
  "disableAllHooks": true
}
```

This turns off every other hook too.

In GitHub Copilot CLI, `copilot plugin disable uno-platform-studio` turns off the whole plugin, its skills included.

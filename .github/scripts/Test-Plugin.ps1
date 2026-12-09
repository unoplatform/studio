#Requires -Version 7
<#
.SYNOPSIS
  Repo checks for the uno-platform-studio plugin that `claude plugin validate` doesn't cover.
#>

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot/../..").Path
$plugin = 'plugins/uno-platform-studio'
$pluginManifest = "$plugin/.claude-plugin/plugin.json"
$errors = [System.Collections.Generic.List[string]]::new()

Push-Location $root
try {
    # --- skills/ must mirror plugins/uno-platform-studio/skills/ (except skills/README.md)
    function Get-Tree([string]$dir) {
        $map = @{}
        foreach ($f in Get-ChildItem $dir -Recurse -File) {
            $map[[IO.Path]::GetRelativePath((Resolve-Path $dir).Path, $f.FullName) -replace '\\', '/'] = (Get-FileHash $f.FullName).Hash
        }
        $map
    }
    $source = Get-Tree "$plugin/skills"
    $mirror = Get-Tree 'skills'
    $mirror.Remove('README.md')
    foreach ($path in @($source.Keys) + @($mirror.Keys) | Sort-Object -Unique) {
        if ($source[$path] -ne $mirror[$path]) {
            $errors.Add("skills/$path differs from $plugin/skills/$path (sync the mirror: copy $plugin/skills/* over skills/)")
        }
    }

    # --- One version across every manifest, and every marketplace pins the plugin to that release tag.
    # main is staging: agents only see what is at the pinned tag.
    $versions = [ordered]@{}
    foreach ($f in $pluginManifest, "$plugin/.codex-plugin/plugin.json") {
        $versions[$f] = (Get-Content $f -Raw | ConvertFrom-Json).version
    }
    foreach ($f in '.claude-plugin/marketplace.json', '.github/plugin/marketplace.json', '.agents/plugins/marketplace.json') {
        $m = Get-Content $f -Raw | ConvertFrom-Json
        $entry = $m.plugins | Where-Object name -EQ 'uno-platform-studio'
        if ($m.metadata) { $versions["$f (metadata.version)"] = $m.metadata.version }
        if ($entry.PSObject.Properties['version']) { $versions["$f (plugins[uno-platform-studio].version)"] = $entry.version }
        $versions["$f (plugins[uno-platform-studio].source.ref)"] = $entry.source.ref
        if ($entry.source.path -ne $plugin) { $errors.Add("${f}: plugin source.path must be '$plugin'") }
        # The `github` owner/repo form is the Copilot marketplace's (.github/plugin/marketplace.json); the `git-subdir` URL form is Claude Code's and Codex's.
        # Claude Code clones over SSH only when the user's key authenticates to github.com, and over HTTPS otherwise (or always, with CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1).
        $expected = $entry.source.source -eq 'github' ? @{ key = 'repo'; value = 'unoplatform/studio' } : @{ key = 'url'; value = 'https://github.com/unoplatform/studio.git' }
        if ($entry.source.($expected.key) -ne $expected.value) { $errors.Add("${f}: plugin source.$($expected.key) must be '$($expected.value)'") }
    }
    $version = $versions[$pluginManifest]
    foreach ($entry in $versions.GetEnumerator()) {
        if ($entry.Value -ne $version) {
            $errors.Add("$($entry.Key) is '$($entry.Value)', expected '$version' (from $pluginManifest)")
        }
    }

    # --- doc/ is laid out for the docs site (CONTRIBUTING.md, Docs). Every toc.yml href names a page; every page is in
    # the toc and opens with frontmatter giving it a uid of its own under Uno.PlatformStudio.Plugin. (any other prefix
    # can collide with a page of the site); each skill has a page whose topic rows, the table rows that open with a
    # name in backticks, are exactly the files of its references/ folder, so a renamed or removed topic leaves no row.
    if (-not (Test-Path doc/toc.yml)) { $errors.Add('doc/toc.yml is missing: doc/ holds the public documentation') }
    else {
        $hrefs = @([regex]::Matches((Get-Content doc/toc.yml -Raw), 'href: (\S+\.md)') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)
        foreach ($href in $hrefs) { if (-not (Test-Path "doc/$href")) { $errors.Add("doc/toc.yml: href '$href' names no file") } }
        $uids = @{}
        foreach ($page in Get-ChildItem doc -Recurse -File -Filter *.md) {
            $rel = [IO.Path]::GetRelativePath("$root/doc", $page.FullName) -replace '\\', '/'
            if ($rel -cnotin $hrefs) { $errors.Add("doc/$rel is not in doc/toc.yml") }
            $uid = [regex]::Match((Get-Content $page.FullName -Raw), '\A---\r?\nuid: (Uno\.PlatformStudio\.Plugin\.\S+)\r?\n---').Groups[1].Value
            if (-not $uid -or $uids[$uid]) { $errors.Add("doc/${rel}: must open with frontmatter holding a 'uid: Uno.PlatformStudio.Plugin.<Name>' that no other page has") } else { $uids[$uid] = $true }
        }
        foreach ($dir in Get-ChildItem "$plugin/skills" -Directory) {
            $page = "doc/skills/$($dir.Name).md"
            if (-not (Test-Path $page)) { $errors.Add("${page}: missing. Every skill has a page in doc/skills/, listed in doc/toc.yml and doc/skills/overview.md"); continue }
            $rows = @([regex]::Matches((Get-Content $page -Raw), '(?m)^\| `([^`]+)` \|') | ForEach-Object { $_.Groups[1].Value })
            $topics = @(Get-ChildItem "$($dir.FullName)/references" -Filter *.md -ErrorAction SilentlyContinue | ForEach-Object BaseName)
            foreach ($topic in $topics | Where-Object { $_ -cnotin $rows }) { $errors.Add("${page}: no table row for the topic '$topic' ($plugin/skills/$($dir.Name)/references/$topic.md)") }
            foreach ($row in $rows | Where-Object { $_ -cnotin $topics }) { $errors.Add("${page}: the table row '$row' names no file in $plugin/skills/$($dir.Name)/references/") }
        }
    }

    # --- Links between skills and to references/ (frontmatter is checked by `agentskills validate`).
    # Each skill is a hub: SKILL.md must route to every file in its references/, and a
    # `references/<topic>.md` mention resolves in the hub named earlier on the same line
    # (for example "the `uno-toolkit` skill (`references/card.md`)"), otherwise in the current skill.
    # Mentions inside fenced code blocks, HTML comments, and the YAML frontmatter do not count.
    function Get-ProseLines([string]$file) {
        $fence = $null; $inComment = $false; $inFrontmatter = $false; $first = $true
        foreach ($line in Get-Content $file) {
            if ($first) { $first = $false; if ($line -eq '---') { $inFrontmatter = $true; continue } }
            if ($inFrontmatter) { if ($line -eq '---') { $inFrontmatter = $false }; continue }
            if ($inComment) { if ($line -match '-->') { $inComment = $false; $line -replace '^.*?-->', '' }; continue }
            # A fence closes only on the same character with at least the opener's length (CommonMark).
            if ($line -match '^\s*(`{3,}|~{3,})') {
                if (-not $fence) { $fence = $Matches[1]; continue }
                if ($Matches[1][0] -eq $fence[0] -and $Matches[1].Length -ge $fence.Length) { $fence = $null; continue }
            }
            if ($fence) { continue }
            $line = $line -replace '<!--.*?-->', ''
            if ($line -match '<!--') { $inComment = $true; $line -replace '<!--.*$', ''; continue }
            $line
        }
    }

    # --- Workflow templates and relative Markdown links (including assets/ and ../ links), in the plugin and in doc/.
    # Each tree is checked against its own files: an install ships only the plugin folder and the docs site only
    # doc/, so a link from one into the other is dead where it is read.
    # A `](#anchor)` link must name a heading of its own file, and a `](page.md#anchor)` link a heading of that page, by
    # GitHub's slug: lowercase, punctuation dropped, spaces to hyphens, and -1, -2, ... on repeats. So a table of
    # contents, or a link from another page, can't drift from the headings it names.
    function Get-HeadingSlugs([string[]]$lines) {
        $slugs = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        foreach ($line in $lines) {
            if ($line -notmatch '^#{1,6}\s+(.+?)\s*#*\s*$') { continue }
            $base = ($Matches[1].ToLowerInvariant() -replace '[^\p{L}\p{N}_\- ]', '') -replace ' ', '-'
            $slug = $base; $n = 0
            while (-not $slugs.Add($slug)) { $slug = "$base-$((++$n))" }
        }
        $slugs
    }
    foreach ($tree in @($plugin, 'doc') | Where-Object { Test-Path $_ }) {
        $treeFiles = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        Get-ChildItem $tree -Recurse -File | ForEach-Object { $treeFiles.Add($_.FullName) | Out-Null }
        foreach ($file in Get-ChildItem $tree -Recurse -File -Filter *.md) {
            $prose = @(Get-ProseLines $file.FullName)
            $slugs = Get-HeadingSlugs $prose
            foreach ($line in $prose) {
                foreach ($m in [regex]::Matches($line, '\[[^\]]*\]\(([^\s)]+)\)')) {
                    $target, $anchor = $m.Groups[1].Value -split '#', 2
                    if (-not $target -and $anchor -and $anchor -notlike 'tab/*' -and -not $slugs.Contains($anchor)) {
                        $errors.Add("$($file.FullName): link '#$anchor' names no heading in the file")
                    }
                    if (-not $target -or $target -match '^[a-zA-Z][a-zA-Z0-9+.-]*:') { continue }
                    $resolved = [IO.Path]::GetFullPath((Join-Path $file.DirectoryName $target))
                    if (-not $treeFiles.Contains($resolved)) {
                        $errors.Add("$($file.FullName): relative link '$target' does not resolve to a file of $tree/ with matching case")
                    }
                    elseif ($anchor -and $resolved -like '*.md' -and -not (Get-HeadingSlugs @(Get-ProseLines $resolved)).Contains($anchor)) {
                        $errors.Add("$($file.FullName): link '$target#$anchor' names no heading in $target")
                    }
                }
            }
        }
    }

    # --- The manually installed Codex agent must carry the same instructions as the plugin agent.
    $agentMarkdown = (Get-Content "$plugin/agents/uno-dev.agent.md" -Raw) -replace "`r`n", "`n"
    $agentToml = (Get-Content "$plugin/codex/uno-dev.toml" -Raw) -replace "`r`n", "`n"
    $markdownBody = [regex]::Match($agentMarkdown, '(?s)\A---\n.*?\n---\n(.*)\z')
    $tomlBody = [regex]::Match($agentToml, '(?s)developer_instructions\s*=\s*"""\n(.*?)\n"""')
    if (-not $markdownBody.Success -or -not $tomlBody.Success -or $markdownBody.Groups[1].Value.Trim() -cne $tomlBody.Groups[1].Value.Trim()) {
        $errors.Add('uno-dev: Markdown and Codex agent instructions differ or cannot be read')
    }
    foreach ($field in 'name', 'description') {
        $markdownValue = [regex]::Match($agentMarkdown, "(?m)^${field}: *([^\n]+)").Groups[1].Value.Trim().Trim('"')
        $tomlValue = [regex]::Match($agentToml, "(?m)^${field} *= *([^\n]+)").Groups[1].Value.Trim().Trim('"')
        if (-not $markdownValue -or $markdownValue -cne $tomlValue) { $errors.Add("uno-dev: Markdown and Codex agent $field differ or are missing") }
    }

    # --- Hooks and skills cite the Hot Reload rule by its alias, "the running-app rule", never by its number, so the
    # rules can be reordered; the alias must stay defined on a numbered rule in uno-build-app's SKILL.md.
    $pluginRoot = (Resolve-Path $plugin).Path
    $ruleSkill = "$pluginRoot/skills/uno-build-app/SKILL.md"
    $citing = Get-ChildItem $pluginRoot -Recurse -File -Include *.md, *.sh, *.toml | Where-Object { $_.FullName -ne $ruleSkill -and (Select-String -Path $_.FullName -Pattern 'running-app rule' -SimpleMatch -Quiet) }
    if ($citing -and -not (Select-String -Path $ruleSkill -Pattern '^\d+\. \*\*[^*]+\*\* \(the running-app rule\)\.' -Quiet)) {
        $errors.Add("uno-build-app/SKILL.md: no numbered rule defines '(the running-app rule)', yet it is cited by: $(($citing | ForEach-Object { $_.FullName.Substring($pluginRoot.Length + 1) }) -join ', ')")
    }

    # --- The plugin version tracks the Uno.Sdk major.minor it is built for (plugin 7.0.x targets Uno.Sdk 7.0),
    # so version.json must name a line that exists on NuGet. On main that line may have only -dev builds;
    # the Release workflow refuses to ship until it has a stable one.
    $line = [regex]::Match((Get-Content version.json -Raw | ConvertFrom-Json).version, '^\d+\.\d+').Value
    $unoSdkVersions = (Invoke-RestMethod 'https://api.nuget.org/v3-flatcontainer/uno.sdk/index.json').versions
    if (-not ($unoSdkVersions | Where-Object { $_ -like "$line.*" })) {
        $errors.Add("version.json: '$line' is not an Uno.Sdk major.minor published on NuGet (the plugin version tracks the Uno.Sdk it is built for)")
    }

    # --- The README's skill table lists every skill once, with the number of files in its references/ folder: "8", or
    # "14 topics + 4 shell templates" (the parts add up). A hand-kept count drifts as soon as a reference is added.
    $tableSkills = [System.Collections.Generic.List[string]]::new()
    foreach ($row in Select-String -Path "$plugin/README.md" -Pattern '^\| `(uno-[a-z-]+)` \|.*\| ([^|]+) \|$') {
        $name = $row.Matches[0].Groups[1].Value
        $cell = $row.Matches[0].Groups[2].Value.Trim()
        $tableSkills.Add($name)
        if (-not (Test-Path "$plugin/skills/$name" -PathType Container)) { $errors.Add("$plugin/README.md: the skill table lists '$name', which is not a skill"); continue }
        $actual = @(Get-ChildItem "$plugin/skills/$name/references" -File -ErrorAction SilentlyContinue).Count
        $claimed = $cell -eq '—' ? 0 : (([regex]::Matches($cell, '\d+') | ForEach-Object { [int]$_.Value }) | Measure-Object -Sum).Sum
        if ($claimed -ne $actual) { $errors.Add("$plugin/README.md: the skill table says '$cell' references for '$name'; references/ holds $actual") }
    }
    foreach ($name in (Get-ChildItem "$plugin/skills" -Directory).Name) {
        $rows = @($tableSkills | Where-Object { $_ -eq $name }).Count
        if ($rows -ne 1) { $errors.Add("$plugin/README.md: the skill table has $rows rows for '$name', expected 1") }
    }

    $hubs = (Get-ChildItem "$plugin/skills" -Directory).Name
    foreach ($dir in Get-ChildItem "$plugin/skills" -Directory) {
        $skill = "$plugin/skills/$($dir.Name)/SKILL.md"
        if (-not (Test-Path $skill)) { $errors.Add("$($dir.Name): missing SKILL.md"); continue }
        $files = @($skill) + @(Get-ChildItem "$plugin/skills/$($dir.Name)/references" -Filter *.md -ErrorAction SilentlyContinue | ForEach-Object FullName)
        $onDisk = @(Get-ChildItem "$plugin/skills/$($dir.Name)/references" -Filter *.md -ErrorAction SilentlyContinue | ForEach-Object Name)
        $routed = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        foreach ($file in $files) {
            $isHub = $file -eq $skill
            $relative = [IO.Path]::GetRelativePath($root, $file) -replace '\\', '/'
            foreach ($line in Get-ProseLines $file) {
                # Retired skill names are only flagged when written as code (`uno-toolkit-card`), so prose like "uno-toolkit-based" passes.
                foreach ($m in [regex]::Matches($line, '`uno-(?:mvux|navigation|toolkit|themes|testing)-[a-z0-9-]+`')) {
                    $errors.Add("${relative}: references retired per-topic skill '$($m.Value)' (it is now a references/ file inside a hub)")
                }
                foreach ($m in [regex]::Matches($line, 'references/([A-Za-z0-9._-]+\.md)')) {
                    $before = $line.Substring(0, $m.Index)
                    $named = [regex]::Matches($before, '(?<![a-z-])uno-[a-z]+(?![a-z-])') | ForEach-Object Value | Where-Object { $_ -in $hubs } | Select-Object -Last 1
                    $hub = $named ? $named : $dir.Name
                    $name = $m.Groups[1].Value
                    # Case-sensitive existence check: CI runs on Linux.
                    $exists = @(Get-ChildItem "$plugin/skills/$hub/references" -Filter *.md -ErrorAction SilentlyContinue | Where-Object { $_.Name -ceq $name }).Count -gt 0
                    if (-not $exists) { $errors.Add("${relative}: '$($m.Value)' does not exist in skill '$hub'") }
                    elseif ($isHub -and $hub -eq $dir.Name) { $routed.Add($name) | Out-Null }
                }
            }
        }
        foreach ($name in $onDisk) {
            if (-not $routed.Contains($name)) { $errors.Add("${skill}: does not route to 'references/$name'") }
        }
    }

    # --- A reference over 100 lines lists its sections near the top (a `](#` link in its first 30 lines), after the
    # sentence that answers, so an agent can see what the file holds and go to the part it needs.
    foreach ($f in Get-ChildItem "$plugin/skills" -Recurse -File -Filter *.md | Where-Object { $_.Directory.Name -eq 'references' }) {
        $lineCount = @(Get-Content $f.FullName).Count
        if ($lineCount -gt 100 -and -not ((Get-Content $f.FullName -TotalCount 30) -match '\]\(#')) {
            $errors.Add("$([IO.Path]::GetRelativePath($root, $f.FullName) -replace '\\', '/'): $lineCount lines and no table of contents in its first 30 lines (add a **Contents:** line of links to its ## sections)")
        }
    }

    # --- A backend's protocol and vendor details live in uno-kiota (its OData pages and one page per vendor).
    # Every other skill states its rule for any backend and points at uno-kiota, so it never names a vendor
    # or an OData query option.
    $backendTerms = '(?i)\b(?:Dataverse|Dynamics 365|Business Central|Power Apps)\b|OData|(?<![\w$])\$(?:skip|apply|orderby|filter|expand|select|count|top|metadata)\b'
    foreach ($f in Get-ChildItem "$plugin/skills" -Recurse -File | Where-Object { $_.FullName -notmatch '[\\/]uno-kiota[\\/]' }) {
        $lineNumber = 0
        foreach ($line in Get-Content $f.FullName) {
            $lineNumber++
            $m = [regex]::Match($line, $backendTerms)
            if ($m.Success) {
                $errors.Add("$([IO.Path]::GetRelativePath($root, $f.FullName) -replace '\\', '/'):${lineNumber}: names '$($m.Value)'; backend and vendor details belong in uno-kiota, and other skills point there")
            }
        }
    }

    # --- Size report. Every file an agent reads stays in its context and is re-read on each later
    # call, so references get a budget. Larger files are split by task; templates and lookup tables
    # that should not be split are exempt but need a table of contents (an `](#` link near the top).
    # 2.4 chars/token was measured from billed context in 2026-10 sessions (each reference's growth of the next call's
    # input, Claude Opus 5.5): these files are dense with code, tables and identifiers. Recalibrate if the model changes.
    $charsPerToken = 2.4
    $referenceBudget = 6000
    $exempt = @{
        'uno-navigation/references/shell-navigationview-template.md' = 'complete template'
        'uno-navigation/references/shell-responsive-template.md'     = 'complete template'
        'uno-navigation/references/shell-tabbar-template.md'         = 'complete template'
        'uno-themes/references/semantic-colors-brushes.md'           = 'lookup table'
    }
    $budget = [System.Collections.Generic.List[string]]::new()
    $sizes = foreach ($f in Get-ChildItem "$plugin/skills" -Recurse -File) {
        $path = [IO.Path]::GetRelativePath("$root/$plugin/skills", $f.FullName) -replace '\\', '/'
        # Count LF line endings so a Windows (CRLF) checkout reports what CI reports.
        $chars = ((Get-Content $f.FullName -Raw) -replace "`r`n", "`n").Length
        $note = ''
        if ($f.Directory.Name -eq 'references' -and $chars -gt $referenceBudget) {
            if ($exempt[$path]) {
                $note = "exempt: $($exempt[$path])"
                if (-not ((Get-Content $f.FullName -TotalCount 30) -match '\]\(#')) { $budget.Add("${path}: exempt from the size budget ($($exempt[$path])) but has no table of contents in its first 30 lines") }
            }
            else {
                $note = 'over budget'
                $budget.Add("${path}: $chars characters, over the $referenceBudget-character reference budget (split it by task)")
            }
        }
        [pscustomobject]@{ File = $path; Characters = $chars; Tokens = [int]($chars / $charsPerToken); Note = $note }
    }
    $sizes = $sizes | Sort-Object Characters -Descending
    $total = ($sizes | Measure-Object Characters -Sum).Sum
    $sizes | Format-Table -AutoSize | Out-String | Write-Host
    Write-Host "Total: $total characters, ~$([int]($total / $charsPerToken)) tokens at $charsPerToken characters per token."
    if ($env:GITHUB_STEP_SUMMARY) {
        @(
            '## Skill file sizes', '',
            "Estimated tokens = characters / $charsPerToken. Reference budget: $referenceBudget characters.", '',
            '| File | Characters | ~Tokens | Note |', '|---|--:|--:|---|'
            $sizes | ForEach-Object { "| ``$($_.File)`` | $($_.Characters) | $($_.Tokens) | $($_.Note) |" }
            "| **Total** | $total | $([int]($total / $charsPerToken)) | |"
        ) | Add-Content $env:GITHUB_STEP_SUMMARY
    }
}
finally {
    Pop-Location
}

$prefix = $env:GITHUB_ACTIONS ? '::error::' : 'ERROR: '
$errors | ForEach-Object { Write-Host "$prefix$_" }
# Warnings until the oversized references are split (#161); then these move to $errors.
$budget | ForEach-Object { Write-Host "$($env:GITHUB_ACTIONS ? '::warning::' : 'WARNING: ')$_" }
if ($errors.Count) { exit 1 }
Write-Host "Plugin checks passed (version $version)."

---
name: dogfood-skill
description: Dogfood a skill or reference of the uno-platform-studio plugin. A fresh agent builds a real Uno app with only the skills; you run that app, check the pages' claims against the NuGet packages and the running app, then fix what the skill got wrong. Use when asked to dogfood, field-test, try out or validate a skill, a reference page or a branch's skill changes against a real app.
---

# Dogfood a skill

A green build and a page that reads well prove little. The test is whether an agent that has **only the skills** builds the app right, and whether that app does what the pages promise when it runs. Once you've read the pages you can't be that agent, so a fresh one builds and you judge. Expect the biggest findings where the page states runtime behavior that nobody ran.

Paths below are relative to the repo root. `<scratch>` is this session's scratchpad.

## 1. Scope

- Pages under test: the ones the user names, else `git diff --stat main...HEAD -- plugins/uno-platform-studio/skills`. Read them in full.
- From them, list every **checkable claim**: package versions where an API appears, defaults, member names that exist or don't, behaviors such as "X is ignored", "without Y nothing shows" or "write Z as usual". Each claim gets checked in step 3 or step 5, or is reported unverified.

## 2. Pin the SDK

- Find the newest `Uno.Sdk` that the pages target: `curl -s https://api.nuget.org/v3-flatcontainer/uno.sdk/index.json`.
- The Extensions, Toolkit and Themes versions it pins are in the nupkg at `targets/netstandard2.0/packages.json`, as `"group": "...", "version": "..."` entries. Download it into `<scratch>` and grep there.
- The installed `unoapp` template may scaffold an older SDK. The builder sets `Uno.Sdk` in `global.json` → `msbuild-sdks`. Confirm the SDK with `dotnet msbuild <app>.csproj -getProperty:UnoSdkVersion`. The package versions it really got are in `obj/project.assets.json`, which has no Uno.Sdk entry.
- Check that `dotnet --list-sdks` has the SDK that the template's TFM needs.

## 3. Check the claims against the packages (you, while step 4 runs)

- Packages are in `~/.nuget/packages/<id>/<version>/`. Ids are often not what you'd guess (`uno.extensions.reactive.winui`, not `.ui`): `ls ~/.nuget/packages | grep -i <word>`. Fetch a missing version from `https://api.nuget.org/v3-flatcontainer/<id>/<v>/<id>.<v>.nupkg` into `<scratch>/pkgs`.
- Uno compiles XAML into the DLL. Resource keys and `ms-appx:///` paths are UTF-16 string literals: search `dll.decode("utf-16-le", errors="ignore")` in Python. Type and member names are ASCII in the same DLL.
- The source checkouts `X:/src/uno.extensions` and `X:/src/uno.toolkit.ui` explain behavior (control templates, operators). They are at HEAD, so say which version you matched against.
- Check each version boundary on both sides. "Absent from 9.x" means opening 9.x, the next major and the first version that has it.

## 4. Build with a fresh agent

Spawn a `general-purpose` agent in the background. **Never a fork, and never build it yourself**: you have read the pages and the brief, so you can no longer see what they fail to say.

Write the brief the way a user would:

- Name **features, not APIs**. Don't name the controls, styles or properties under test. Phrase one requirement vaguely (e.g. "placeholders shaped like the content") to test the routing.
- Cover **every page under test and the seams between them**, for example one area through a `FeedView` and one through a command.
- Cover every state the pages talk about: first load, refresh, empty, error, and a **second error in a row**. A scenario picker that the fake service reads makes them reachable.
- Make slow things slow enough to screenshot: a fake service with a 3–5 s delay, no backend.

Give it these facts:

- The skills are in `plugins/uno-platform-studio/skills/`. It starts from each hub's `SKILL.md` and follows the routing, like an installed plugin.
- It creates the app with the `uno-build-app` skill in `<scratch>/dogfood/<AppName>/` on the pinned `Uno.Sdk`, never inside this repo. Desktop and WASM only.
- It builds both until clean, runs the Desktop app, and doesn't edit the skills.

Require this **report**:

- every skill page it opened;
- every place it guessed, searched the docs, or read package source or decompiled code, and why;
- every build or runtime error and its fix;
- every place it chose against a page or found two pages disagreeing, and why;
- the final XAML and Model in full.

The guess list and the deviations are the main finding.

## 5. Run it and review it yourself

- Build Desktop and WASM yourself. Drive Desktop with `.claude/skills/dogfood-skill/drive-desktop.ps1`; its header lists the step functions. Capture each state from the brief, then **look at the screenshots**.
  - Use real clicks (`Click-Id`) on chips and selection, not UIA Toggle.
  - Check the app's output too: the driver prints error lines from stdout and stderr.
- **Run what the builder avoided.** When it worked around an API under test, or never used one, change the app temporarily to use it. Back up the files and restore them after with `cp` and a rebuild. `mv` keeps the backup's old mtime, so the incremental build skips the restored file and the app keeps the variant. Recheck the pages' claims on that variant: defaults, the state after a second failure, what happens without a required merge.
- Grep the app for the anti-patterns the pages forbid, and read its XAML and Model against each critical rule.
- WASM: `playwright-core` from the scratchpad with the cached Chromium. If you only build WASM and don't run it, say so.

## 6. Classify, then fix

Every finding is one of:

- **wrong**: the page states something false. Fix the fact, and every page that repeats it: hub rules, routing rows, cross-links.
- **silent**: the agent had to guess or search. Add what it needed, in the page it was reading at that moment.
- **ignored**: the page was right, but the agent did otherwise. Strengthen the wording, or move the rule up to the hub's critical rules or routing row. Consider an eval case under `evals/<skill>/` (see `evals/README.md`; running evals is billed, so ask first).
- **upstream**: a product or template bug. Don't work around it silently. Document the behavior with the version you saw it on, and list it for the user to file.

Then:

- Edit only `plugins/uno-platform-studio/skills/`, then sync the mirror (`CONTRIBUTING.md`, *Syncing the mirror*). Bump the README reference counts if the number of pages changed.
- Write only behavior you saw or read in source, stamped with the version.
- Run `pwsh .github/scripts/Test-Plugin.ps1`, plus `Test-EvalCases.ps1` if you touched `evals/`. Watch the 6,000-character warning on pages you extended.
- Commit as `fix(skills): ...`, separate from the feature commit. Don't push.

If the fixes change a recommendation, run step 4 again with a **new** agent and the same brief, and confirm the new guidance holds.

## 7. Report

Give the user:

- **first**, any recommendation the run reversed;
- the SDK pin and the app's path;
- the states verified, with screenshot paths;
- each finding with its class and fix;
- the upstream candidates, not filed;
- anything left unverified: heads not run, claims not checked.

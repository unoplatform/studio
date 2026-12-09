---
uid: Uno.PlatformStudio.Plugin.Skills.BuildApp
---

# uno-build-app

The workflow skill. It takes an agent from a brief to a working, checked result: discovery, a short blueprint, one complete feature built and exercised before its pattern is repeated, and an honest completion report. The [`uno-dev` agent](../uno-dev-agent.md) loads it first, and any agent can run it without `uno-dev`.

It owns the process. The domain skills supply the mechanics, and `uno-build-app` names the one each step needs.

## When the agent loads it

Whenever the work is more than one control or one API:

- creating a new Uno Platform app from a brief;
- adding a page, screen or feature to an existing app, such as a page with its data, attaching photos or files, saving settings or offline data;
- repairing a broken page or feature.

It is not for WPF, WinUI-only or .NET MAUI projects. For a single control or API question, the agent loads the matching domain skill alone.

## Modes

The skill first classifies the request, so a typo fix does not get the process of a new app.

| Your request | Mode | What the agent does first |
|---|---|---|
| *Build me an app*, in an empty folder | New app | Reads the brief and assets, checks the SDK and templates, writes the blueprint |
| *Add settings*, in an existing app | Feature | Locates the current settings, navigation, services and conventions |
| *Rebuild the orders page* | Repair | Repairs the existing page in place; never scaffolds a replacement |
| Several projects and no obvious target | Discovery | Infers the target from the request; asks only if the choice matters |
| *Why does this binding fail?* | Diagnostic | Inspects the narrow path and the generated code; no app plan |
| *Make this card match the design* | Scoped visual | Inspects the card and the theme; checks the changed states |
| A typo, a resource value, a one-line fix | Trivial edit | Makes the edit and confirms it; no blueprint, checkpoint or report |

## The phases

1. **Inspect and scope.** The target project, the mode, the project's own agent instructions, and the build and test failures that exist before anything changes.
2. **Blueprint**, for a new app only, written after scaffolding and before any app source.
3. **Feature contract.** For each feature: what triggers it and what results, who owns the state, the navigation in and out, the data source and persistence, the loading, empty and error states, and the checks that will prove it.
4. **Select a recipe and skills.** Only the domain skills this feature needs.
5. **Implement one complete feature.** The slice that exercises the risky pattern, wired end to end.
6. **Build once, start, then exercise.** After the start, each edit is confirmed through Hot Reload, not another build.
7. **Recover.** After two equivalent failed repairs, the agent changes strategy: a reproducer, the generated code, the documentation, or a reported blocker.
8. **Repeat and finish.** The verified pattern is reused for the remaining features, then the agent reports.

## Rules you will notice

The skill holds a set of rules the agent applies from the first edit. The ones that shape what you see:

- **An existing app keeps its architecture, navigation and theme.** The agent fixes only what the requested work needs, and reports other problems instead of repairing them.
- **It asks only when the answer matters:** a business rule, roles or access, data ownership, payments, a destructive action or an integration contract.
- **No unrequested packages, SDK or target changes.** It never removes a target or a feature to make a check pass.
- **Real behaviour.** If the app presents data as saved, it persists. A missing backend is reported as a gap, never faked.
- **Every control gets an automation id**, so the app can be driven and checked reliably.
- **A running app is edited, not rebuilt.** Edits go through Hot Reload; see [Hot Reload hooks](../hooks.md).
- **Pages use the theme.** No color literals, font sizes or copied control templates in a page.
- **Every page has a narrow layout,** and every list has loading, empty, no-match and error states.
- **It never claims a check it did not run.**

## What it produces

| Output | When |
|---|---|
| Blueprint | A new app, before any app source is written |
| Checkpoint | Substantial work, updated at milestones so another session can resume |
| Handoff note | On request, for another agent or machine |
| Completion report | At the end of every task larger than a trivial edit or a diagnosis |

The report's closing line is one of *Implementation complete; verification complete*, *Implementation complete; verification incomplete* or *Implementation incomplete*. See [The report](../uno-dev-agent.md#the-report).

## Topics

| Topic | Read when |
|---|---|
| `discovery` | The start of every mode but New app |
| `new-app` | A new app: the template command, the default stack, the targets, the blueprint |
| `architecture-baseline` | Designing a new app or a substantive feature |
| `existing-app` | Feature, Repair and Scoped visual modes |
| `design` | Before the first page's XAML; any theme, color, typography or layout work; visual acceptance |
| `design-values` | The brief or design gives its own colors, font sizes, typeface, radii or spacing |
| `accessibility` | Writing a page: names, headings, live regions and landmarks for assistive technology |
| `verification` | Building, testing and exercising each target |
| `recipes` | Choosing an implementation pattern and its acceptance checks |
| `sample-data` | The brief asks for offline use, sample data or a demo mode beside a live backend |
| `finish` | A new app, before the report: app identity, icon and splash, template leftovers, the Release build |
| `checkpoint` | Substantial work, handoff, resuming |

## Requirements

Any agent that can read files and run the .NET CLI. Runtime checks use the [Uno App MCP](../mcp-servers.md), other available UI automation, or existing runtime tests. Checks that cannot run are reported as not run.

## Example prompts

```text
Build me a reading tracker with a yearly goal setting.
```

```text
Add a page that lists our customers from the API, with search and a details page.
```

```text
The settings page loses the selected theme after a restart. Fix it.
```

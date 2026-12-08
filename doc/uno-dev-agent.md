---
uid: Uno.PlatformStudio.Plugin.UnoDev
---

# The `uno-dev` agent

`uno-dev` is the agent the plugin adds to your AI coding agent. Start here rather than with individual skills: select `uno-dev` and describe what you want in plain language.

It is built for Uno Platform apps: MVUX, Uno.Extensions Navigation, and the desktop, WebAssembly, Android and iOS targets. It is not meant for WPF, WinUI-only or .NET MAUI projects.

> [!NOTE]
> This page is about the agent that runs inside Claude Code, GitHub Copilot or Codex. The agent built into the Uno Platform Studio app is described in [Uno Platform Studio Agent](xref:Uno.PlatformStudio.Agent).

## Start it

| Agent | How |
|---|---|
| Claude Code | `claude --agent uno-platform-studio:uno-dev` |
| GitHub Copilot CLI | `copilot --agent uno-dev`, or pick **uno-dev** with `/agent` |
| OpenAI Codex CLI | [Install the agent file](agents/codex.md#install-the-uno-dev-agent), then name `uno-dev` in your prompt |
| Any other agent | No agent: [invoke the `uno-build-app` skill](#without-the-agent), which holds the same workflow |

## What to ask it

- **A new app from a brief.** *Build me a reading tracker with a yearly goal setting.*
- **A feature for an existing app.** *Add a settings page with a dark mode switch that is remembered between launches.*
- **A repair.** *The orders page shows nothing after a refresh. Fix it.*
- **A diagnosis.** *Why does the Save button stay disabled?*

A brief can be a sentence or a document with screens, data and rules. The agent reads the brief, the assets you give it and the project before it asks anything, and it asks only when the answer changes a business rule, access, data ownership, payments, a destructive action or an integration contract.

## How it works

The agent loads the [`uno-build-app`](skills/uno-build-app.md) skill, which owns the process, and then the domain skill each step needs.

1. **It picks a mode.** A new app, a feature, a repair, a diagnosis, a visual change or a one-line edit each get a process of the right size. Only a new app gets a written blueprint.
2. **It inspects before editing.** It reads your project's agent instructions, README and the code around the change. An existing app keeps its architecture, its MVUX or MVVM pattern, its navigation and its theme.
3. **It builds one complete feature first.** View, model, service, registration, navigation and a test, for the slice that carries the most risk.
4. **It runs that feature.** It builds once, starts the app and exercises the feature through the [Uno App MCP](mcp-servers.md). After the start, edits go through Hot Reload instead of another build.
5. **It repeats the verified pattern** for the remaining features, and re-checks what a later change could have broken.
6. **It reports.**

## The report

Every substantial task ends with a completion report that separates what ran, what failed, what could not run and what you waived, per target. It closes with exactly one of these lines:

- **Implementation complete; verification complete.**
- **Implementation complete; verification incomplete.** Followed by the missing checks, targets and reasons.
- **Implementation incomplete.** Followed by the gaps.

The agent never reports a check it did not run as passed. If the App MCP is not available, the runtime checks appear as not run.

## What it leaves in your project

Trivial edits leave nothing behind. Substantial work, such as a new app or several features, leaves:

- **A blueprint**, for a new app only: a short design document, written where your repository keeps design docs, or as `docs/architecture.md` when there is no convention.
- **A checkpoint**, updated at milestones so another session can resume the work: `.uno/ai/tasks/<task-id>.md`, or your repository's own place for task notes. The agent adds `.uno/ai/` to `.gitignore` if it is not ignored yet, and says so in the report. It never deletes a checkpoint; cleaning up is your choice.
- **A handoff note**, only when you ask for one, that another agent or machine can continue from.

## Without the agent

The workflow lives in the `uno-build-app` skill, so every agent can run it without `uno-dev`. In Claude Code:

```text
/uno-platform-studio:uno-build-app Build me a reading tracker with a yearly goal setting.
```

In other agents, name the skill in your prompt:

```text
Use the uno-build-app skill to build a reading tracker with a yearly goal setting.
```

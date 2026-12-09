---
uid: Uno.PlatformStudio.Plugin.Overview
---

# Uno Platform Studio agent plugin

The `uno-platform-studio` plugin teaches AI coding agents to build cross-platform .NET apps with Uno Platform. It gives the agent you already use a workflow for building an app or a feature, a reference for each Uno Platform area, and a way to check its work in the running app.

It installs in **Claude Code**, **GitHub Copilot CLI**, **GitHub Copilot in VS Code** and **OpenAI Codex CLI**. Agents without plugin support, such as Cursor, Gemini CLI, Windsurf and Cline, can use the same skills as plain folders.

The plugin is open source, published from the [`unoplatform/studio`](https://github.com/unoplatform/studio) repository.

## What is in the plugin

| Part | What it does |
|---|---|
| [The `uno-dev` agent](uno-dev-agent.md) | You describe an app, a feature or a defect in plain language. It plans the work, builds and runs the first feature before repeating its pattern, and ends with a report of which checks ran, which failed and which could not run. |
| [Eleven skills](skills/overview.md) | `uno-build-app` is the workflow the agent follows. `uno-platform` routes any Uno Platform request. Nine domain skills hold the detail: `uno-mvux`, `uno-navigation`, `uno-toolkit`, `uno-themes`, `uno-authentication`, `uno-kiota`, `uno-charts`, `uno-maps` and `uno-testing`. |
| [Hot Reload hooks](hooks.md) | While an app is running, they keep the agent on Hot Reload instead of rebuilding and restarting the app after each edit. |

## What each agent gets

| | Claude Code | Copilot CLI | Copilot in VS Code | Codex CLI | Other agents |
|---|---|---|---|---|---|
| Installs as a plugin | Yes | Yes | Yes | Yes | No, copy the skill folders |
| Skills | Yes | Yes | Yes | Yes | Yes |
| `uno-dev` agent | Yes | Yes | If the agent picker lists it | Yes, installed by hand | No, use the `uno-build-app` skill |
| Hot Reload hooks | Yes | Run, without effect | Not confirmed | Session start note only | No |

Where the hooks do not run or have no effect, the skills carry the same Hot Reload rule as text, so the agent still follows it. See [which agents run them](hooks.md#which-agents-run-them).

## Requirements

- **An Uno Platform development environment.** The agent builds and runs your app with the .NET SDK and the Uno Platform tooling on your machine. Set it up as described for your agent: [Claude Code](xref:Uno.GetStarted.AI.Claude), [Codex](xref:Uno.GetStarted.AI.Codex), [GitHub Copilot CLI](xref:Uno.GetStarted.AI.CopilotCLI), [Cursor](xref:Uno.GetStarted.AI.Cursor) or [Google Antigravity](xref:Uno.GetStarted.AI.GoogleAntigravity).
- **The two Uno MCP servers.** The documentation MCP grounds the agent's answers in the official Uno Platform documentation. The App MCP lets the agent start your app, read its visual tree, click, type and take screenshots. Neither is bundled in the plugin: see [Uno MCP servers](mcp-servers.md).

The skills still load without the MCP servers. The agent then works from the skills alone and reports the runtime checks it could not perform as not run.

## Get started

1. Install the plugin in your agent:
   - [Claude Code](agents/claude-code.md)
   - [GitHub Copilot CLI](agents/copilot-cli.md)
   - [GitHub Copilot in VS Code](agents/copilot-vscode.md)
   - [OpenAI Codex CLI](agents/codex.md)
   - [Cursor and other agents](agents/other-agents.md)
2. Start the [`uno-dev` agent](uno-dev-agent.md) and describe what you want, for example:

    ```text
    Build me a reading tracker with a yearly goal setting.
    ```

3. Read the report it ends with. It states what was built, what was checked in the running app, and what could not be checked.

## Which Uno Platform version it targets

The plugin version follows the Uno.Sdk line it was verified against: plugin `7.0.x` targets Uno.Sdk 7.0. See [Versions and updates](versions.md).

## Feedback

[Open an issue](https://github.com/unoplatform/studio/issues/new/choose) to report a bug, a wrong or missing piece of guidance in a skill, or to suggest an enhancement. Ask questions in [Discussions](https://github.com/unoplatform/studio/discussions) or on the [Discord server](https://platform.uno/uno-discord).

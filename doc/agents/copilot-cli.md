---
uid: Uno.PlatformStudio.Plugin.CopilotCli
---

# Use the plugin in GitHub Copilot CLI

GitHub Copilot CLI gets the skills and the `uno-dev` agent. Recent versions also run the [Hot Reload hooks](../hooks.md), which need a POSIX `sh` on the `PATH` (on Windows, Git for Windows provides one), but the agent does not receive what they print; the skills carry the same rule as text.

## Before you install

Set up your environment and register the Uno MCP servers as described in [Get Started with GitHub Copilot CLI](xref:Uno.GetStarted.AI.CopilotCLI). The plugin works without them, with the limits listed in [Uno MCP servers](../mcp-servers.md).

## Install

```bash
copilot plugin marketplace add unoplatform/studio
copilot plugin install uno-platform-studio@uno-platform
```

The install reports the number of skills it installed.

## Start the `uno-dev` agent

```bash
copilot --agent uno-dev
```

Or pick **uno-dev** with `/agent` inside a session. Then describe what you want: a new app from a brief, a feature for an existing Uno Platform app, or a defect to fix. See [The `uno-dev` agent](../uno-dev-agent.md).

## Use the skills without the agent

Copilot loads a skill by itself when your request matches its description. To run the app-building workflow without the agent, name its skill in your prompt:

```text
Use the uno-build-app skill to add a settings page with a dark mode switch.
```

The [skills overview](../skills/overview.md) lists every skill.

## Update

```bash
copilot plugin update uno-platform-studio
```

## Uninstall

```bash
copilot plugin uninstall uno-platform-studio
copilot plugin marketplace remove uno-platform
```

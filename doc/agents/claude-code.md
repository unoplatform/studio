---
uid: Uno.PlatformStudio.Plugin.ClaudeCode
---

# Use the plugin in Claude Code

Claude Code gets every part of the plugin: the skills, the `uno-dev` agent and the Hot Reload hooks.

## Before you install

Set up your environment and register the Uno MCP servers as described in [Get Started with Claude Code](xref:Uno.GetStarted.AI.Claude). The plugin works without them, with the limits listed in [Uno MCP servers](../mcp-servers.md).

## Install

Run these inside Claude Code:

```text
/plugin marketplace add unoplatform/studio
/plugin install uno-platform-studio@uno-platform
```

If prompted, run `/reload-plugins` or restart the session. Then run `/skills` and check that the `uno-platform-studio:` skills are listed.

## Start the `uno-dev` agent

```bash
claude --agent uno-platform-studio:uno-dev
```

Then describe what you want: a new app from a brief, a feature for an existing Uno Platform app, or a defect to fix. See [The `uno-dev` agent](../uno-dev-agent.md).

## Use the skills without the agent

In a normal session, Claude Code loads a skill by itself when your request matches its description. To run the app-building workflow explicitly, invoke its skill:

```text
/uno-platform-studio:uno-build-app Build me a reading tracker with a yearly goal setting.
```

Any other skill is invoked the same way, for example `/uno-platform-studio:uno-testing`. The [skills overview](../skills/overview.md) lists them all.

## Hooks

Claude Code is the only agent that loads the plugin's two hooks. They need a POSIX `sh` on the `PATH`; on Windows, Git for Windows provides one. See [Hot Reload hooks](../hooks.md) for what they do and how to turn them off.

## Update

Open the plugin on the **Installed** tab of `/plugin` and select **Update now**, or run this in your shell:

```bash
claude plugin update uno-platform-studio@uno-platform
```

## Uninstall

```text
/plugin uninstall uno-platform-studio@uno-platform
/plugin marketplace remove uno-platform
```

Removing the marketplace also uninstalls the plugins installed from it, so the first line is optional.

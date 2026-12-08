---
uid: Uno.PlatformStudio.Plugin.Codex
---

# Use the plugin in OpenAI Codex CLI

OpenAI Codex CLI gets the skills from the plugin. The `uno-dev` agent is installed by hand, because Codex plugins cannot bundle agents yet ([openai/codex#18988](https://github.com/openai/codex/issues/18988)). Of the [Hot Reload hooks](../hooks.md), only the session start note takes effect in Codex, and only once you trust the plugin's hooks; the skills carry the same rule as text.

## Before you install

Set up your environment and register the Uno MCP servers as described in [Get Started with Codex](xref:Uno.GetStarted.AI.Codex). The plugin works without them, with the limits listed in [Uno MCP servers](../mcp-servers.md).

## Install

```bash
codex plugin marketplace add unoplatform/studio
codex plugin add uno-platform-studio@uno-platform
```

## Install the `uno-dev` agent

After installing the plugin, download [`uno-dev.toml`](https://github.com/unoplatform/studio/blob/main/plugins/uno-platform-studio/codex/uno-dev.toml) and save it as a Codex [custom agent](https://developers.openai.com/codex/subagents), in one of:

- `.codex/agents/uno-dev.toml` in your project, for that project only;
- `~/.codex/agents/uno-dev.toml`, for every project.

Then name the agent in your prompt:

```text
Have uno-dev build a reading tracker with a yearly goal setting.
```

See [The `uno-dev` agent](../uno-dev-agent.md) for what it does. Delete the file to remove the agent.

## Use the skills without the agent

Codex loads a skill by itself when your request matches its description. To run the app-building workflow without the agent, name its skill in your prompt:

```text
Use the uno-build-app skill to add a settings page with a dark mode switch.
```

The [skills overview](../skills/overview.md) lists every skill.

## Update

Codex has no plugin update command. Refresh the marketplace, then install the plugin again:

```bash
codex plugin marketplace upgrade uno-platform
codex plugin add uno-platform-studio@uno-platform
```

If you installed the agent, download `uno-dev.toml` again too.

## Uninstall

```bash
codex plugin remove uno-platform-studio@uno-platform
codex plugin marketplace remove uno-platform
```

If you installed the agent, also delete `uno-dev.toml`.

---
uid: Uno.PlatformStudio.Plugin.Troubleshooting
---

# Troubleshooting

## The skills do not appear after installing

In Claude Code, run `/reload-plugins` or restart the session, then check with `/skills`. In other agents, start a new session after installing.

## The agent does not use a skill

An agent chooses skills from their names and descriptions. If a request does not trigger one:

- Mention Uno Platform, or work in a folder that holds an Uno Platform app.
- Name the skill in your prompt, for example *use the `uno-navigation` skill*.
- Check that you do not have a very large number of other skills installed. Hosts cap the text they show the model about installed skills, and past that cap descriptions are shortened or dropped. See [how skills load](skills/overview.md#how-skills-load).

## The same skills are listed twice

This happens when the plugin is installed and the standalone `uno-*` folders are also in the agent's skills directory, or when an older copy is enabled next to a checkout. Keep one copy.

## Old skill names such as `uno-mvux-feed-basics` no longer exist

They became reference files inside the skill for their domain. See [Migrating from the per-topic skills](versions.md#migrating-from-the-per-topic-skills).

## The report says runtime checks were not run

The agent could not reach the running app. Check that the Uno App MCP is registered and that its `uno_app_*` tools are listed in your agent. See [Uno MCP servers](mcp-servers.md) and [AI agents common issues](xref:Uno.UI.CommonIssues.AIAgents).

## The agent answers from memory instead of the documentation

Register the Uno documentation MCP. See [Uno MCP servers](mcp-servers.md).

## `uno-dev` is missing in Codex

Codex plugins cannot bundle agents yet. [Install the agent file by hand](agents/codex.md#install-the-uno-dev-agent).

## The hooks do nothing on Windows

The hooks are POSIX `sh` scripts. Install Git for Windows and make sure `sh` is on the `PATH` of the shell that starts your agent. See [Hot Reload hooks](hooks.md#requirements).

## The agent still rebuilds the app after every edit

- In an agent where [the hooks take effect](hooks.md#which-agents-run-them), check that they run and that the `uno-devserver` tool is on the `PATH`, so the agent is told whether each edit was applied.
- In the other agents the rule is text in the skills. Start the work with the `uno-dev` agent or the `uno-build-app` skill so the rule is loaded from the first edit.

## A skill says something wrong or leaves something out

[Open an issue](https://github.com/unoplatform/studio/issues/new/choose). Include the plugin version, the Uno.Sdk version of your app and the prompt.

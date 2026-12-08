---
uid: Uno.PlatformStudio.Plugin.Versions
---

# Versions and updates

## The plugin version follows Uno.Sdk

Plugin `<major>.<minor>.<patch>` targets Uno.Sdk `<major>.<minor>`: plugin `7.0.x` was verified against Uno.Sdk 7.0. The patch number is the plugin's own and does not track Uno.Sdk patches.

This scheme starts with release 7.0.0. The earlier releases, 1.0.0 and 1.1.0, do not follow an Uno.Sdk line.

Uno Platform APIs change between releases, so the skills are most accurate for an app on the matching Uno.Sdk line. The marketplaces offer the latest release only. To use the skills of an earlier line, [copy the skill folders](agents/other-agents.md) from a release tag of that line. 7.0 is the first line.

## What a marketplace install gives you

A marketplace install uses the latest [release](https://github.com/unoplatform/studio/releases), not the latest code on `main`. The `main` branch targets the next Uno.Sdk minor, so it can describe APIs that only have `-dev` builds yet.

## Update

| Agent | How |
|---|---|
| Claude Code | Open the plugin on the **Installed** tab of `/plugin` and select **Update now**, or run `claude plugin update uno-platform-studio@uno-platform` in your shell. |
| GitHub Copilot CLI | Run `copilot plugin update uno-platform-studio`. |
| OpenAI Codex CLI | Codex has no plugin update command. Refresh the marketplace with `codex plugin marketplace upgrade uno-platform`, then run `codex plugin add uno-platform-studio@uno-platform` again. |
| Standalone skill folders | Pull the newer release tag and copy the `uno-*` folders again, replacing the old ones. |

In GitHub Copilot in VS Code, use the editor's plugin update command, or uninstall and install the plugin again.

## Try unreleased changes

Clone [`unoplatform/studio`](https://github.com/unoplatform/studio) and load the plugin from the checkout:

```bash
# Claude Code
claude --plugin-dir ./plugins/uno-platform-studio --agent uno-platform-studio:uno-dev

# GitHub Copilot CLI
copilot --plugin-dir ./plugins/uno-platform-studio
```

For Codex, copy every folder under `skills/` into your project's `.agents/skills/`, then [install the agent file](agents/codex.md#install-the-uno-dev-agent).

Do not enable an older installed copy of the same skills in that session.

## Migrating from the per-topic skills

The 1.x releases shipped one skill per topic, such as `uno-mvux-feed-basics` or `uno-toolkit-card`. Each of them is now a reference file inside the skill for its domain, with the `uno-<domain>-` prefix dropped:

| 1.x releases | 7.0 and later |
|---|---|
| `uno-toolkit-card` | `uno-toolkit/references/card.md` |
| `uno-navigation-tabbar` | `uno-navigation/references/tabbar.md` |
| `uno-mvux-overview` | `uno-mvux/references/overview.md` |
| The two testing skills | `uno-testing/references/ui.md` and `uno-testing/references/assertions.md` |

A plugin install migrates by updating. If you copied individual skill folders into an agent without plugin support, delete them and [copy the domain folders](agents/other-agents.md) instead.

One skill per topic was too many for an agent to list: most hosts cap the text they show the model about installed skills, and beyond that cap the skills stop triggering. See [how skills load](skills/overview.md#how-skills-load).

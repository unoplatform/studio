---
uid: Uno.PlatformStudio.Plugin.Skills.Overview
---

# Skills overview

A skill is a folder of instructions an AI coding agent loads when a task calls for it. The plugin ships eleven. You do not invoke them one by one: the agent reads their names and descriptions, and loads the ones your request needs.

## The skills

| Skill | Kind | Covers |
|---|---|---|
| [`uno-build-app`](uno-build-app.md) | Workflow | Building an app or a feature from a brief: discovery, blueprint, build, verification, report. Loads the domain skills as each step needs them. |
| [`uno-platform`](uno-platform.md) | Entry point | Routes any Uno Platform request to the right skills and sets the project-wide rules. Also covers Hot Design previews. |
| [`uno-mvux`](uno-mvux.md) | Domain | MVUX state management: feeds, states, `FeedView`, commands, selection, pagination, messaging, validation. |
| [`uno-navigation`](uno-navigation.md) | Domain | Uno.Extensions.Navigation: routes, regions, navigation from XAML and code, data passing, dialogs, app shells. |
| [`uno-toolkit`](uno-toolkit.md) | Domain | Uno Toolkit controls and attached-property extensions, responsive layout, lightweight styling. |
| [`uno-themes`](uno-themes.md) | Domain | Material Design 3, the Simple theme, and the semantic colors, brushes, typography and control styles they share. |
| [`uno-authentication`](uno-authentication.md) | Domain | Uno.Extensions.Authentication: custom, MSAL, OpenID Connect and web sign-in, the login flow, tokens on API calls. |
| [`uno-kiota`](uno-kiota.md) | Domain | Typed API clients generated from OpenAPI with Kiota, and OData services such as Dataverse. |
| [`uno-charts`](uno-charts.md) | Domain | Charts with LiveCharts2 and ScottPlot. |
| [`uno-maps`](uno-maps.md) | Domain | Interactive maps with Mapsui. |
| [`uno-testing`](uno-testing.md) | Domain | Checking the running app through the Uno App MCP: visual tree, interaction, screenshots, assertions. |

## How the skills fit together

- **`uno-build-app` owns the process.** For anything larger than one control or one API question, it decides the steps and names the domain skill each step needs. The [`uno-dev` agent](../uno-dev-agent.md) loads it first.
- **`uno-platform` is the map.** When a request mentions Uno Platform without naming an area, it points the agent at the right skills and states the rules every change must respect, such as adding features through `<UnoFeatures>` and keeping an app's MVUX or MVVM pattern.
- **The domain skills supply the mechanics.** Most requests touch two or three. *Add a products page that lists items from our API with a bottom tab* uses `uno-navigation` for the tab shell and route, `uno-mvux` for the list and its loading states, `uno-kiota` for the API call and `uno-toolkit` for the `TabBar`.

## How skills load

Each domain skill is a hub. Its `SKILL.md` says when to use it, lists its topics and states the rules that matter most. The detail sits in a `references/` folder, one short guide per topic, and the agent reads only the topic the task calls for.

```text
uno-mvux/
├── SKILL.md            when to use it, the topic map, the critical rules
└── references/
    ├── feed-basics.md  one guide per topic
    ├── pagination.md
    └── ...
```

This keeps two costs low:

- **The listing.** An agent decides whether to load a skill from its name and description, and every host caps how much of that listing it shows the model. With one skill per topic, most of the catalog was shown to the model as bare names or left out, and those skills never triggered. Eleven skills all stay listed.
- **The context.** Loading a skill costs one hub. A topic costs one more short file, read only when needed.

The skill pages in this section list each skill's topics by the name of its reference file, so `feed-basics` on the [`uno-mvux`](uno-mvux.md) page is `uno-mvux/references/feed-basics.md`.

## Grounding in the documentation

The skills hold the patterns and the mistakes to avoid. For API details they tell the agent to search the official documentation through the Uno documentation MCP, which is correct for your version. See [Uno MCP servers](../mcp-servers.md).

## Using a skill directly

Describe the task and let the agent choose. To force a skill, name it:

```text
Use the uno-themes skill to restyle the login page with our brand colors.
```

In Claude Code, a skill is also a command:

```text
/uno-platform-studio:uno-themes Restyle the login page with our brand colors.
```

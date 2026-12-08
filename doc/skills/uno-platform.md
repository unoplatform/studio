---
uid: Uno.PlatformStudio.Plugin.Skills.Platform
---

# uno-platform

The entry point. It is a map: it tells the agent which skills a request needs and lists the rules every Uno Platform change must respect. It also holds the guide to Hot Design previews.

## When the agent loads it

Whenever you mention Uno Platform, an Uno project (`UnoFeatures`, `Uno.Sdk`, Uno.Extensions, Uno Toolkit), WinUI XAML in a cross-platform context, Hot Design, Hot Reload or Uno Platform Studio, or ask to scaffold, extend, restyle, navigate, preview, test or fix an Uno Platform app. It triggers even when the request only says *the app* or names a page, a control or a feature.

## How it routes

| The request involves | Skill |
|---|---|
| A new app, a page, screen or feature, or a broken feature | [`uno-build-app`](uno-build-app.md) first, then the skills its steps name |
| Loading data, binding input, models, lists, selection, paging | [`uno-mvux`](uno-mvux.md) |
| Pages, routes, back navigation, dialogs, tab bars, the app shell | [`uno-navigation`](uno-navigation.md) |
| Uno Toolkit controls and attached-property extensions | [`uno-toolkit`](uno-toolkit.md) |
| Colors, brushes, typography, Material Design 3, the Simple theme, dark mode | [`uno-themes`](uno-themes.md) |
| Login, sign-out, tokens on API calls, Microsoft Entra ID, OpenID Connect | [`uno-authentication`](uno-authentication.md) |
| Calling a web API, OpenAPI documents, generated Kiota clients | [`uno-kiota`](uno-kiota.md) |
| Charts, graphs, sparklines, KPI trends | [`uno-charts`](uno-charts.md) |
| Maps, pins, routes, locators | [`uno-maps`](uno-maps.md) |
| Verifying the running app | [`uno-testing`](uno-testing.md) |
| Hot Design previews | The `previews` topic of this skill |

## Project-wide rules it sets

- **Features are added through `<UnoFeatures>`** in the project file, not through raw NuGet package references. The Uno SDK resolves the versions.
- **An app keeps its presentation pattern.** An MVVM app stays MVVM; MVUX is the default only for new apps.
- **The XAML dialect is WinUI 3.** No WPF, UWP-only, Xamarin.Forms or .NET MAUI syntax.
- **Platform controls over hand-built approximations.** A rounded `Border` with a background is a card, so the agent uses `CardContentControl`.
- **API details come from the documentation,** through the [Uno documentation MCP](../mcp-servers.md), not from memory.
- **Changes are verified in the running app** before the agent finishes.

## New apps

For a new project, the stack the plugin supports best is MVUX, Navigation and Toolkit with the Simple theme, which is what `dotnet new unoapp -preset recommended` generates. The agent uses Material when the brief asks for Material Design, and MVVM when you ask for it.

## Topics

| Topic | Covers |
|---|---|
| `previews` | A page, control, style or data template shown in Hot Design's Previews panel with sample or mock data |
| `previews-check` | Checking those previews in the running app |

## Example prompts

```text
What do I need to add to this Uno app to call our REST API and show the results in a list?
```

```text
Add a preview of the product card with sample data.
```

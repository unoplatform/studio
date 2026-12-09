---
uid: Uno.PlatformStudio.Plugin.Skills.Themes
---

# uno-themes

[Uno Themes](xref:Uno.Themes.Overview) for Uno Platform apps: Material Design 3, the Simple theme, and the semantic design language both implement. That language is a color palette with its generated brushes, a type scale, and control style keys that keep the same names in either theme.

The skill keeps an agent from hard-coding a color, a font family or a font size in a page. Pages use semantic brushes and styles, so a rebrand or a dark mode switch is a change to the theme and not to every page.

## When the agent loads it

Whenever an app needs colors, brushes, fonts, typography, dark mode, elevation, `{ThemeResource}` keys, a button, text box or floating action button style, *make it look like Material*, *match our brand colors* or the Simple look. It also loads for any XAML that hard-codes a `Color`, a `FontFamily` or a `FontSize`.

The agent reads it before restyling any control.

## Topics

| Topic | The task |
|---|---|
| `semantic-colors-brushes` | Pick a brush, a text style or a control style that works in any theme; which brush for text on a surface, an error banner or a call to action; how the palette, the brushes and the control keys layer, and which override wins |
| `material` | Install Material, set up `MaterialTheme`, the Material control styles, the floating action button, elevation, icons |
| `material-customization` | Change the primary color or the fonts for Material, seed colors, the Theme Builder, migration between versions |
| `simple` | The Simple theme, which is the default of the recommended template preset: `SimpleTheme`, its palette, its font, density and corner radius |
| `simple-styles` | Danger buttons, error inputs, `Expander`, `AutoSuggestBox`, `ToolTip`, `PersonPicture`, overlay and scrim brushes in the Simple theme |

## What to know

An app created with `dotnet new unoapp -preset blank` uses Fluent and has neither `SimpleTheme` nor `MaterialTheme`. The semantic keys this skill describes do not resolve there. The agent then uses the WinUI resources, or adds a theme only with your consent.

## Works with

- [`uno-toolkit`](uno-toolkit.md), for the theme setup and lightweight styling of the Toolkit controls.
- [`uno-testing`](uno-testing.md), to confirm a restyle renders correctly in light and dark in the running app.
- [`uno-charts`](uno-charts.md) and [`uno-maps`](uno-maps.md), which paint from the same color keys.

## Example prompts

```text
Use our brand color #5B4CF5 as the primary color across the app.
```

```text
Add a dark mode switch to the settings page.
```

```text
The delete button should look destructive.
```

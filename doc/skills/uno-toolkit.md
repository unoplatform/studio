---
uid: Uno.PlatformStudio.Plugin.Skills.Toolkit
---

# uno-toolkit

Uno Toolkit (`Uno.Toolkit.UI`) controls and helpers for Uno Platform apps: the controls, the attached-property extensions, responsive layout, lightweight styling and C# Markup.

Its main job is to stop an agent from hand-building what the Toolkit already provides. A rounded `Border` with a background is a card, a row of buttons that switches views is a `TabBar`, and the skill points the agent at the control.

## When the agent loads it

Whenever an app needs a card or tile, tabs or a bottom bar, an app bar with a back button, a side drawer or bottom sheet, chips, tags or filters, a loading overlay or skeleton, a shadow, notch, safe-area or keyboard handling, a responsive layout, flexbox or Figma-style spacing, a splash screen, zoom and pan, a form focus flow or a carousel. It triggers even when you ask for a `Border`, a `Grid` or a `StackPanel` that one of these controls should replace.

## Control topics

| Topic | The need |
|---|---|
| `card` | A card, a tile, an elevated, filled or outlined container (`CardContentControl`) |
| `tabbar` | Bottom, top or vertical tabs with icons, labels and badges (`TabBar`) |
| `segmented-controls` | Two to five mutually exclusive inline options, a view switcher |
| `navigationbar` | A page app bar with a title, a back button and action buttons (`NavigationBar`) |
| `drawer` | A swipe-open side drawer, a bottom sheet, a gesture flyout (`DrawerControl`) |
| `chip` | Chips, tags, filter pills, tag input, suggestions (`Chip`, `ChipGroup`) |
| `safearea` | Content under a notch, a status bar, a home indicator or the on-screen keyboard (`SafeArea`) |
| `autolayout` | Figma auto-layout rows and columns with spacing and alignment (`AutoLayout`) |
| `flexpanel` | CSS flexbox: grow, shrink, basis, wrapping, gaps (`FlexPanel`) |
| `loadingview` | A spinner or loading slot while a command or state is busy (`LoadingView`) |
| `skeletonview` | Skeleton or shimmer placeholders while content loads (`SkeletonView`) |
| `shadowcontainer` | Layered drop shadows or inset shadows (`ShadowContainer`) |
| `divider` | A thin separator line, with an optional subheader (`Divider`) |
| `extendedsplashscreen` | A loading screen that extends the native splash (`ExtendedSplashScreen`) |
| `zoomcontentcontrol` | Zoom and pan for images, maps and documents (`ZoomContentControl`) |
| `responsive` | One layout adapting to phone, tablet and desktop (`ResponsiveExtension`, `ResponsiveView`) |

## Setup, theming and extension topics

| Topic | The need |
|---|---|
| `getting-started` | Install the Toolkit, pick a theme, scaffold from the CLI; the Simple look for Toolkit controls |
| `material-theme` | The Material Design 3 look for Toolkit controls |
| `cupertino-theme` | The iOS look for Toolkit controls |
| `csharp-markup` | Fluent C# instead of XAML |
| `lightweight-styling` | Recolor or respace a control without rewriting its template |
| `resource-extensions` | Per-control resource overrides, visual variants |
| `command-extensions` | Fire a command from Enter, an item click, a toggle or a tap without code-behind |
| `input-extensions` | Form focus flow, keyboard dismissal, the Next and Done return keys |
| `itemsrepeater-extensions` | Selection or fetch-on-scroll on an `ItemsRepeater` |
| `selector-extensions` | Sync a `PipsPager` with a `FlipView` or `ListView` carousel |
| `flipview-extensions` | Previous and Next arrows on a `FlipView` for desktop |
| `progress-extensions` | Toggle every `ProgressRing` and `ProgressBar` in a subtree |
| `statusbar-extensions` | Status bar icon color and background on mobile |
| `tabbaritem-extensions` | What a second tap on the selected tab does: back navigation, scroll to top |
| `visualstatemanager-extensions` | Visual states driven by a view-model property |
| `ancestor-binding` | Bind from inside a `DataTemplate` to the page view model |
| `system-theme-helper` | Read or switch dark and light mode from C# |

## Works with

- [`uno-navigation`](uno-navigation.md), to wire `TabBar`, `NavigationBar` and `DrawerControl` into routes and back navigation.
- [`uno-themes`](uno-themes.md), for the design systems, brushes and typography the Toolkit controls consume.
- [`uno-mvux`](uno-mvux.md), for the feeds, states and commands the controls bind to.

## Example prompts

```text
Show each product in a card with its image, name and price.
```

```text
The Save button is hidden behind the keyboard on Android. Fix it.
```

```text
Make this page two columns on desktop and one on a phone.
```

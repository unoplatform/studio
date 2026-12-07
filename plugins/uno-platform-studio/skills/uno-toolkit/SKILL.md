---
name: uno-toolkit
description: "Uno Toolkit (Uno.Toolkit.UI, xmlns:utu) controls and helpers for Uno Platform apps: TabBar, NavigationBar, CardContentControl, Chip/ChipGroup, DrawerControl, SafeArea, AutoLayout, LoadingView, SkeletonView, ShadowContainer, Divider, ExtendedSplashScreen, ZoomContentControl, segmented controls, ResponsiveView/ResponsiveExtension, attached-property extensions (Command, Input, ItemsRepeater, PipsPager, FlipView, Progress, StatusBar, TabBarItem, VisualStateManager, AncestorBinding, ResourceExtensions), lightweight styling, Material/Cupertino resources, and C# Markup. Use whenever an Uno app needs a card or tile, tabs or bottom bar, app bar with back button, side drawer or bottom sheet, chips/tags/filters, loading overlay or skeleton, shadow, notch/safe-area/keyboard handling, responsive layout, flexbox or Figma-style spacing, splash screen, zoom/pan, form focus flow, carousel, or a command on a list row tap, even when the user asks for a Border, Grid, or StackPanel that one of these controls should replace."
metadata:
  author: uno-platform
  category: toolkit
---

# Uno Toolkit

Uno Toolkit is the control and helper library that ships with Uno Platform projects (`<UnoFeatures>Toolkit</UnoFeatures>`, `xmlns:utu="using:Uno.Toolkit.UI"`). Generic agents reach for raw `Border`, `Grid`, and code-behind where a Toolkit control already exists, and they invent member names on the controls they do know. This skill routes you to the one-page reference for each control and lists the rules that catch those mistakes.

## Workflow

1. Find the need in the topic map and read the matching `references/*.md` before writing XAML. Each reference is short and names the exact properties; do not guess member names from CSS, WPF, or MAUI memory.
2. The reference answers the common case; the docs pages it names are for what it leaves out. Then search with `uno_platform_docs_search(...)` and fetch only the section you need: `uno_platform_docs_fetch(sourcePath="…", anchor="…")`, both values from a search result. A whole page is 2,000 to 6,000 tokens that stay in context for the rest of the session. Never pass a URL, `.html` link, or hand-built path.
3. Check the generated XAML against the critical rules below; most are compile-clean but render wrong or empty at runtime.

## Topic map

### Controls

| Task / need | Read | Key API |
|-------------|------|---------|
| Card, tile, elevated/filled/outlined container (any rounded `Border` with a background) | `references/card.md` | `CardContentControl`, `ElevatedCardContentControlStyle` (Material and Simple), `Content="{Binding}"` |
| Bottom tabs, top tabs, vertical tabs with icons, labels, badges | `references/tabbar.md` | `TabBar`, `TabBarItem`, `BottomTabBarStyle` (Material and Simple; `CupertinoBottomTabBarStyle`) |
| 2 to 5 mutually exclusive inline options, view switcher | `references/segmented-controls.md` | `TabBar` + `CupertinoSegmentedStyle` / `CupertinoSlidingSegmentedStyle` (Cupertino package only) |
| Page app bar with title, back button, action buttons | `references/navigationbar.md` | `NavigationBar`, `MainCommand`, `PrimaryCommands` |
| Swipe-open side drawer, bottom sheet, gesture flyout | `references/drawer.md` | `DrawerControl`, `DrawerFlyoutPresenter`, `DrawerOpenDirection` |
| Chips, tags, filter pills, tag input, suggestions (any pill the user selects or toggles) | `references/chip.md` | `Chip`, `FilterChipStyle` (Material and Simple), `ItemsRepeaterExtensions` selection, `ChipGroup` |
| Content under a notch, status bar, home indicator, or the on-screen keyboard | `references/safearea.md` | `SafeArea`, `Insets="SoftInput"` |
| Figma auto-layout rows/columns with spacing and alignment | `references/autolayout.md` | `AutoLayout`, `Spacing`, `Justify`, `CounterAlignment` |
| CSS flexbox: grow/shrink/basis, wrapping, gaps (in Toolkit 11.0.0-dev.142, not in 9.x) | `references/flexpanel.md` | `FlexPanel`, `Grow`, `Basis`, `Wrap`, `ColumnGap` |
| Spinner or loading slot while a command or state is busy | `references/loadingview.md` | `LoadingView`, `ILoadable`, `CompositeLoadableSource` |
| Skeleton or shimmer placeholders while content loads or refreshes | `references/skeletonview.md` | `SkeletonView`, `SkeletonPresenter`, `utu:Skeleton.PlaceholderCount`; a `FeedView` puts a `SkeletonPresenter` in its `ProgressTemplate` (`uno-mvux`) |
| Layered drop shadows or inset shadows | `references/shadowcontainer.md` | `ShadowContainer`, `Shadow`, `IsInner` |
| Thin separator line, optional subheader | `references/divider.md` | `Divider`, `SubHeader` |
| Loading screen that extends the native splash | `references/extendedsplashscreen.md` | `ExtendedSplashScreen`, `Init(this)` on Android |
| Zoom and pan images, maps, documents | `references/zoomcontentcontrol.md` | `ZoomContentControl`, `ZoomLevel`, `AutoFitToCanvas`, `FitToCanvas()` |
| One layout adapting to phone, tablet, desktop | `references/responsive.md` | `{utu:Responsive ...}`, `ResponsiveView`, `ResponsiveLayout` |

### Attached-property extensions and setup

| Task / need | Read | Key API |
|-------------|------|---------|
| Install Toolkit, pick a theme, CLI scaffold | `references/getting-started.md` | `<UnoFeatures>Toolkit;Material</UnoFeatures>` (or `SimpleTheme`, `Cupertino`), `dotnet new unoapp -toolkit` |
| Material Design 3 look for Toolkit controls | `references/material-theme.md` | `MaterialToolkitTheme`, `Colors` (`ThemeColors`) |
| Simple look for Toolkit controls (the recommended template preset) | `references/getting-started.md` | `SimpleToolkitTheme` (`xmlns:utus="using:Uno.Toolkit.UI.Simple"`) |
| iOS look for Toolkit controls | `references/cupertino-theme.md` | `CupertinoToolkitResources` |
| Fluent C# instead of XAML | `references/csharp-markup.md` | `Uno.Toolkit.WinUI.Markup` |
| Recolor or respace a control without rewriting its template | `references/lightweight-styling.md` | `{StyleVariant}{ShortControlName}{Property}{State}` resource keys |
| Per-control resource overrides, visual variants | `references/resource-extensions.md` | `utu:ResourceExtensions.Resources` |
| Fire a command from Enter, item click, toggle, or tap without code-behind | `references/command-extensions.md` | `utu:CommandExtensions.Command` |
| Form focus flow, keyboard dismiss, Next/Done return key | `references/input-extensions.md` | `utu:InputExtensions.AutoFocusNext`, `ReturnType` |
| Selection or fetch-on-scroll on `ItemsRepeater` | `references/itemsrepeater-extensions.md` | `utu:ItemsRepeaterExtensions.SelectedItem`, `SelectionMode` |
| Sync a `PipsPager` with a `FlipView` or `ListView` carousel | `references/selector-extensions.md` | `utu:SelectorExtensions.PipsPager` |
| Previous/Next arrows on `FlipView` for desktop | `references/flipview-extensions.md` | `FlipViewExtensions` |
| Toggle every `ProgressRing`/`ProgressBar` in a subtree | `references/progress-extensions.md` | `utu:ProgressExtensions.IsActive` |
| Status bar icon color and background on mobile | `references/statusbar-extensions.md` | `utu:StatusBar.Foreground`, `StatusBar.Background` |
| Re-click behaviour on the selected tab (back navigation, scroll to top) | `references/tabbaritem-extensions.md` | `utu:TabBarItemExtensions.OnClickBehaviors`, `OnClickBehaviorsTarget` |
| Visual states driven by a view-model property | `references/visualstatemanager-extensions.md` | `utu:VisualStateManagerExtensions.States` |
| Bind from inside a `DataTemplate` to the page ViewModel | `references/ancestor-binding.md` | `{utu:AncestorBinding}`, `{utu:ItemsControlBinding}` |
| Read or switch dark/light mode from C# | `references/system-theme-helper.md` | `SystemThemeHelper.SetRootTheme` |

## Critical rules

- **A rounded `Border` with a background, padding, or border brush is a card. Write it as `CardContentControl`.** `CardContentControl` gives correct elevation, corner radius, theming, and accessibility for free; `Border` stays right only for plain fills without rounding, clipping with `CornerRadius` alone, and primitives inside a `ControlTemplate`. Hairlines are `utu:Divider`. A `Style` with `TargetType="Border"` that sets the radius and the background is the same card one step removed: target `utu:CardContentControl` and base the style on a card style.
- **A pill the user selects or toggles is a `Chip`. Write it as `utu:Chip` with a chip style** (`FilterChipStyle` for a filter or a choice), not as a rounded `Border` or a restyled `Button`: the chip carries the checked, pointer-over, and focus states. A bound row of them is an `ItemsRepeater` with `ItemsRepeaterExtensions` selection and the `Chip` as the template root. A read-only label such as a status tag is not a chip; a `Border` stays right for it.
- **Never use `Card`.** Its fixed slots (Header, SubHeader, Avatar) fight custom layouts. `CardContentControl` with a `ContentTemplate` is the only card control to use.
- **`CardContentControl` inside any `DataTemplate` gets `Content="{Binding}"`.** Set it so the inner `ContentTemplate`'s DataContext is the item being rendered. Do not use indexed bindings (`Items[0].Label`) inside card templates.
- **A card nothing clicks sets `IsClickable="False"`.** `IsClickable` defaults to `True`, which gives the card pointer-over and pressed states like a button. Keep it on only when tapping the card selects the item or navigates; turn it off on summary tiles, stats, grouping containers, and cards whose actions are their own `Button`s (`references/card.md`).
- **`CardContentControl` sizes to content.** Set `HorizontalAlignment="Stretch"` (and `VerticalAlignment="Stretch"` for pane-filling cards) on the control itself; sizing the inner content does nothing.
- **Any mobile page with a `TextBox` or `PasswordBox` needs `SafeArea` with `Insets="SoftInput"`** (or `SoftInput,Bottom`). The keyboard will cover the inputs otherwise. A form's fields also take `utu:InputExtensions`, so the keyboard moves through them: `AutoFocusNext="True"` and `ReturnType="Next"` on each field, `ReturnType="Done"` with `AutoDismiss="True"` on the last (`references/input-extensions.md`). Use `SafeArea` as well for footers and bottom bars that must clear the home indicator, gesture bar, or notch.
- **`TabBar` always gets an explicit style**, applied to the `TabBar`, not to items. Without it the control renders unstyled. `BottomTabBarStyle`, `TopTabBarStyle`, and `VerticalTabBarStyle` resolve only under the Material and Simple toolkit themes; Cupertino ships `CupertinoBottomTabBarStyle`, `CupertinoSegmentedStyle`, and `CupertinoSlidingSegmentedStyle` (and their `*ItemStyle`s) and nothing else. `SegmentedStyle` and `SegmentedTabBarStyle` do not exist, and Material and Simple ship no segmented style. Wiring tabs to pages is navigation work: see the `uno-navigation` skill (`references/tabbar.md`) for `uen:Region.Name` on each `TabBarItem`.
- **`NavigationBar.MainCommand` is an `AppBarButton`**; `PrimaryCommands` and `SecondaryCommands` take `ICommandBarElement`s (`AppBarButton`, `AppBarToggleButton`, `AppBarSeparator`). There is no `NavigationBarMainCommand` type. For plain back navigation omit `MainCommand`: under the default `MainCommandMode="Back"` the bar calls `Frame.GoBack()` itself, and a bound `GoBackCommand` navigates back twice. In Toolkit 11 the bar is drawn in XAML on every platform, iOS and Android included (the native presenter is gone).
- **Do not invent member names.** The references list the real surface. Known traps: `AutoLayout` children use `utu:AutoLayout.CounterAlignment` (not `CounterAxisAlignment`); `FlexPanel` has `ColumnGap`/`RowGap` (no `Gap`, no `Order`, no `Flex` shorthand) and `Basis` beats `Width`; `ZoomContentControl` has a settable `ZoomLevel` and `AutoFitToCanvas` (there is no `AutoFit`, `Zoom`, or `ZoomTo`); `ProgressExtensions.IsActive` (not `IsExecuting`); `CommandExtensions` has no `CommandTrigger`; `StatusBar.Foreground` is an enum (`None`, `Light`, `Dark`, `Auto`, `AutoInverse`), not a brush; `SystemThemeHelper` has no `ThemeChanged` event; `VisualStateManagerExtensions.States` is plural and goes on a `Control`, with the `VisualStateGroups` on its first child; `Skeleton` has `Ignore`, `Shape` and `PlaceholderCount` only (no `IsEnabled` or `PlaceholderTemplate`).
- **Pick the layout panel by the language of the request.** Figma auto-layout frames (negative spacing, absolute children) mean `AutoLayout`; CSS terms (`flex-grow`, `justify-content`, wrapping) mean `FlexPanel`, which ships in Toolkit 11.0.0-dev.142 (Uno.Sdk 7.0.0-dev.77) but not in Toolkit 9.x. On an older Toolkit, confirm `utu:FlexPanel` resolves before using it; otherwise use `AutoLayout` or `Grid` (there is no `WrapPanel` in the Toolkit or WinUI; the CommunityToolkit ships one). `AutoLayout` cannot wrap; `FlexPanel` cannot use negative gaps. Equal flex columns need both `Grow="1"` and `Basis="0"`.
- **`ResponsiveExtension` is a markup extension** (`{utu:Responsive Narrow=..., Wide=...}`), never an element. `ResponsiveView` is the element form that swaps whole templates. The window's width decides layout in XAML, through these or visual states with an `AdaptiveTrigger`, never by reading `ActualWidth`, `SizeChanged` or `XamlRoot.Size` in code-behind to swap panels or columns (`references/responsive.md`). Prefer the Toolkit's two over an `AdaptiveTrigger` where the page is checked in a preview: the trigger follows the window, not the preview's size. **Every page gets a narrow layout this way, in a desktop app too**, since its window is resizable: that reference says what each kind of page does below the `Wide` breakpoint and how to check it.
- **`ItemsRepeater` has no selection of its own.** `ItemsRepeaterExtensions` attached properties are the canonical way to add `SelectionMode`, `SelectedItem`, and incremental loading; pair with the `uno-mvux` skill for paginated feeds.
- **`SelectorExtensions.PipsPager` goes on the `FlipView`/`ListView`, not on the `PipsPager`**, and `NumberOfPages` is managed for you.
- **`ShadowContainer` inner shadows need `Background` on the container**, not on the child. The control ships in `Uno.Toolkit.Skia.WinUI`, which Uno.Sdk 7 adds for `Toolkit` on every Skia head (`Skia` is implied when no renderer is named); list `Skia` explicitly only for a WinAppSDK head or a WebGpu-only app.
- **Prefer lightweight styling over custom styles.** Override `{StyleVariant}{ShortControlName}{Property}{State}` resource keys (`ChipForegroundPointerOver`, `FilledCardContentBorderBrushPressed` under Material; Simple ships fewer state keys, such as `ChipForegroundChecked` and `FilledCardContentBorderBrush`) at app, page, or control scope (`ResourceExtensions`) instead of copying templates; copy the exact key from the control's doc table. The theme keeps working and dark mode stays correct.
- **One theme dictionary per app, matched to the `UnoFeatures` theme.** `MaterialToolkitTheme` (`Toolkit;Material`) replaces the older `MaterialTheme` + `ToolkitResources` pair; `SimpleToolkitTheme` (`Toolkit;SimpleTheme`, `xmlns:utus="using:Uno.Toolkit.UI.Simple"`) does the same for Simple and is what the recommended template emits. For the iOS look (`Toolkit;Cupertino`) merge `CupertinoColors`, `CupertinoFonts`, `CupertinoResources`, then `ToolkitResources` and `CupertinoToolkitResources`; there is no `CupertinoToolkitTheme` type. All go in `App.xaml` `<Application.Resources>`.
- **A loading skeleton is generated, never drawn.** With Toolkit 11.0.1 (Uno.Sdk 7.0 stable) or later, wrap the content in `utu:SkeletonView` (or a `SkeletonPresenter` where the content is not in the tree yet) instead of hand-made gray `Border`s; bind `IsLoading` or set `Source`, since `IsLoading` defaults to `true`, and set `utu:Skeleton.PlaceholderCount` on an empty list or it gets no rows (`references/skeletonview.md`). Never wrap an MVUX `FeedView` in one: its `ProgressTemplate` holds a `SkeletonPresenter` over its value template (the `uno-mvux` skill, `references/feedview-skeleton.md`).
- **`ExtendedSplashScreen` on Android needs `ExtendedSplashScreen.Init(this)` in `MainActivity.OnCreate`.** The activity argument is required. For what may go inside its content when navigation regions are involved, see the `uno-navigation` skill (`references/setup.md`).

## Related skills

- `uno-navigation` for wiring `TabBar`, `NavigationBar`, and `DrawerControl` into routes, regions, and back navigation.
- `uno-themes` for the Material and Simple design systems, semantic brushes, and typography that Toolkit controls consume.
- `uno-mvux` for the feeds, states, and commands that `LoadingView`, `CommandExtensions`, and `ItemsRepeaterExtensions` bind to.

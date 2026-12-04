# Uno Toolkit SkeletonView

> **Availability:** `SkeletonView`, `SkeletonPresenter` and the `Skeleton` attached properties ship in Uno.Toolkit 11.0.1, the Toolkit of every Uno.Sdk 7.0 stable, and are absent from Toolkit 10.x (Uno.Sdk 6.x) and earlier. On an older Toolkit, use a `ProgressRing` instead.

## Key Principles (Stable)

The Toolkit **generates the placeholders from the real layout**: one rounded bar per `TextBlock`, `Image`, `Shape`, button or input control, at its actual position, with a shimmer sweeping across. Never draw skeleton bars by hand (gray `Border`s, a skeleton-bar `Style`, a copy of the page's layout): wrap the content instead.

- XAML namespace: `xmlns:utu="using:Uno.Toolkit.UI"`
- **Content is in the tree while loading** (bound to data that is still loading, or refreshing): wrap it in `utu:SkeletonView`.
- **Content is not in the tree while loading** (a `LoadingView`'s `LoadingContent`, a `ProgressTemplate`, a control template): use `utu:SkeletonPresenter` with a `ContentTemplate`; it instantiates a data-less copy and derives the skeleton from it.
- **MVUX `FeedView`**: a `SkeletonPresenter` over its value template in its `ProgressTemplate`, never a `SkeletonView` around it; the `uno-mvux` skill, `references/feedview-skeleton.md`.
- **`IsLoading` defaults to `true`.** A `SkeletonView` with neither `IsLoading` bound nor `Source` set shimmers forever. `Source` takes an `ILoadable` (an MVUX Model method's generated command, another async command, `LoadableSource`) and drives `IsLoading` from `IsExecuting`.
- **Empty lists get no rows unless `utu:Skeleton.PlaceholderCount` is set** on the list or an ancestor (`0` by default in a `SkeletonView`). A `SkeletonPresenter` fills the empty lists of its template with `PlaceholderCount` rows, `4` when none is set. The list needs an `ItemTemplate` (not an `ItemTemplateSelector`) that tolerates a `null` DataContext.
- Toolkit resources must be loaded (`MaterialToolkitTheme`, `SimpleToolkitTheme`, or `ToolkitResources`), or the control has no template and shows nothing.

```xml
<utu:SkeletonView Source="{Binding LoadPeopleCommand}">
    <StackPanel Spacing="8">
        <TextBlock Text="Team" utu:Skeleton.Ignore="True" />
        <ListView ItemsSource="{Binding People}"
                  ItemTemplate="{StaticResource PersonRowTemplate}"
                  utu:Skeleton.PlaceholderCount="3" />
    </StackPanel>
</utu:SkeletonView>

<utu:LoadingView Source="{Binding LoadPeopleCommand}">
    <ListView ItemsSource="{Binding People}" ItemTemplate="{StaticResource PersonRowTemplate}" />
    <utu:LoadingView.LoadingContent>
        <utu:SkeletonPresenter utu:Skeleton.PlaceholderCount="3">
            <utu:SkeletonPresenter.ContentTemplate>
                <DataTemplate>
                    <ListView ItemTemplate="{StaticResource PersonRowTemplate}" />
                </DataTemplate>
            </utu:SkeletonPresenter.ContentTemplate>
        </utu:SkeletonPresenter>
    </utu:LoadingView.LoadingContent>
</utu:LoadingView>
```

### Properties

| Member | Default | Use |
|---|---|---|
| `IsLoading` | `true` | Bind to the busy flag, or set `Source` |
| `Source` | `null` | `ILoadable` whose `IsExecuting` drives `IsLoading` |
| `EnableShimmer` | `true` | `False` for static placeholders (reduced motion) |
| `ShimmerDuration` | `0:0:1.5` | One sweep |
| `SkeletonBackground`, `ShimmerBrush` | theme resources | Placeholder fill; highlight band (`null` removes it) |
| `PlaceholderCornerRadius` | `4` | Rectangles only |
| `utu:Skeleton.Ignore` | `False` | Element and subtree stay visible, no placeholder: static headers and labels |
| `utu:Skeleton.Shape` | `Auto` | `Rectangle` or `Circle`; collapses a complex element (avatar `Image` in a `Border`) into one shape |
| `utu:Skeleton.PlaceholderCount` | `0` | Rows for empty lists; a local `0` vetoes an ancestor's value |

There is **no** `Skeleton.IsEnabled`, `Skeleton.PlaceholderTemplate`, `SkeletonView.ItemCount` or `ShimmerColor`. Restyle every skeleton app-wide with the lightweight styling keys `SkeletonViewBackground`, `SkeletonViewShimmerBrush` and `SkeletonViewCornerRadius` (see `references/lightweight-styling.md`).

### Getting a realistic skeleton

- An empty, stretched `TextBlock` becomes a full-width line: give it `HorizontalAlignment="Left"` with a `MinWidth`, or a `Width`.
- Fixed-size elements (avatars, thumbnails) keep their size, so give them `Width` and `Height`.
- A decorative `Rectangle` or a `Button` spanning an area becomes one big block: mark it `utu:Skeleton.Ignore="True"`.
- Elements outside the `SkeletonView` are not covered: wrap each area that loads.
- Covered elements are hidden through `Opacity`; don't animate their `Opacity` while loading.
- `ProgressExtensions.IsActive="False"` pauses the shimmer like it stops a `ProgressRing`; `LoadingView` does this for its loading slot.

## Docs, for what this page does not cover

Use these when the sections above do not answer the question: search, then fetch only the section you need, with the `anchor` from the search result. A whole page stays in context for the rest of the session.

```
uno_platform_docs_search("Uno Toolkit SkeletonView skeleton placeholders shimmer")
```

Primary documentation page: **SkeletonView**: `external/uno.toolkit.ui/doc/controls/SkeletonView.md`. Fetch with `uno_platform_docs_fetch(sourcePath="external/uno.toolkit.ui/doc/controls/SkeletonView.md", anchor="…")`.

## Related Skills

- `references/loadingview.md` — Swapping content for a loading slot driven by an `ILoadable`
- `references/progress-extensions.md` — Pausing progress controls and the shimmer in a subtree

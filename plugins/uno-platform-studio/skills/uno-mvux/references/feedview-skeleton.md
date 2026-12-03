# FeedView Skeleton Loading

> **Availability:** `SkeletonFeedViewStyle` ships in Uno.Extensions 8.1.0-dev.42 (Uno.Sdk 7.1.0-dev.59) and later, not in 8.0.x (Uno.Sdk 7.0 stable), where the `StaticResource` does not resolve. Below dev.42 a `FeedView` with a bound `Source` stays on the skeleton forever. On an older SDK, write a `ProgressTemplate` instead.

## Key Principles (Stable)

When the app has the `Toolkit` UnoFeature (`xmlns:mvux="using:Uno.Extensions.Reactive.UI"`, `xmlns:utu="using:Uno.Toolkit.UI"`), give a `FeedView` the skeleton style instead of writing a `ProgressTemplate`. The placeholders are generated from the value template by the Toolkit's `SkeletonView` (the `uno-toolkit` skill, `references/skeletonview.md`), so there is no skeleton markup to write:

```xml
<Page.Resources>
    <ResourceDictionary>
        <ResourceDictionary.MergedDictionaries>
            <ResourceDictionary Source="ms-appx:///Uno.Extensions.Reactive.UI/View/FeedView.xaml" />
        </ResourceDictionary.MergedDictionaries>
    </ResourceDictionary>
</Page.Resources>

<mvux:FeedView Source="{Binding People}"
               Style="{StaticResource SkeletonFeedViewStyle}"
               utu:Skeleton.PlaceholderCount="6">
    <DataTemplate>
        <ListView ItemsSource="{Binding Data}" ItemTemplate="{StaticResource PersonTemplate}" />
    </DataTemplate>
</mvux:FeedView>
```

- **Merge `FeedView.xaml`** in the page or once in `App.xaml`; the key does not resolve otherwise. For every `FeedView` in the app, put an implicit `<Style TargetType="mvux:FeedView" BasedOn="{StaticResource SkeletonFeedViewStyle}">` next to that merge.
- **Toolkit resources must be loaded** (`MaterialToolkitTheme`, `SimpleToolkitTheme` or `ToolkitResources`), or the loading state shows nothing.
- **`ProgressTemplate` is ignored** by this style. `NoneTemplate` and `ErrorTemplate` still apply: write them as for any list.
- **First load:** a skeleton of the value template, with `utu:Skeleton.PlaceholderCount` rows (default `4`) in each empty list. **Refresh:** the shown content is covered by placeholders matching it. Refreshing a `None` result shows no indicator.
- **The value template must lay out without data.** Give images and avatars a fixed size; an empty stretched `TextBlock` is a full-width bar; elements whose `Visibility` is bound to data don't appear in the skeleton. Tune with `utu:Skeleton.Ignore` and `utu:Skeleton.Shape`.

## Docs, for what this page does not cover

Use these when the sections above do not answer the question: search, then fetch only the section you need, with the `anchor` from the search result. A whole page stays in context for the rest of the session.

```
uno_platform_docs_search("MVUX FeedView SkeletonFeedViewStyle skeleton loading")
```

Primary documentation pages: **FeedView** (section *Skeleton loading*): `external/uno.extensions/doc/Learn/Mvux/FeedView.md`; **SkeletonView**: `external/uno.toolkit.ui/doc/controls/SkeletonView.md`.

## Related Skills

- `references/feedview.md` — FeedView templates and the four states of a list
- `uno-toolkit` skill, `references/skeletonview.md` — `SkeletonView` and `SkeletonPresenter` outside a `FeedView`

# FeedView Control

## Key Principles (Stable)

- XAML namespace: `xmlns:mvux="using:Uno.Extensions.Reactive.UI"`
- `Source` property binds to the feed/state: `Source="{Binding MyFeed}"`
- Inside templates, access the data via `{Binding Data}` (e.g., `{Binding Data.Name}`)
- The default `<DataTemplate>` content child acts as the `ValueTemplate`
- FeedView automatically provides a `Refresh` command — no need to create one manually. In the value template, bind `Command="{Binding Refresh}"`. `ErrorTemplate` and `ProgressTemplate` get the exception and the progress flag as their DataContext, not the `FeedViewState`, so `{Binding Refresh}` there binds to nothing and the button does nothing: name the `FeedView` and bind `Command="{Binding Refresh, ElementName=MyFeedView}"`. `Refresh` reloads only a feed that a refresh reaches (`references/feed-basics.md`); on a feed derived from an `IState` the button disables itself and nothing reloads
- FeedView handles all state transitions (loading → value → error) without code-behind
- A list inside a FeedView needs no code-behind either: the tapped row comes from the selection state (`references/selection.md`) and more rows from the paginated feed (`references/pagination.md`), not from `ItemClick`, `SelectionChanged` or scroll handlers in the page's `.xaml.cs`

## Understand FeedView Templates

The templates:
- **ValueTemplate** (default `<DataTemplate>`) — shown when data is available
- **ProgressTemplate** — shown during loading
- **ErrorTemplate** — shown when an error occurs
- **NoneTemplate** — shown when there is no data
- **UndefinedTemplate** — shown before the feed has produced any message (the initial "not loaded yet" state); `None` and `Undefined` also accept plain content instead of a template

## Four states on every list

Every `FeedView` over a list writes all four, on every page and not only the first one built:

| State | Template | Shows |
|---|---|---|
| Loading | `ProgressTemplate`: with Toolkit 11.0.1 (Uno.Sdk 7.0 stable) or later, a `utu:SkeletonPresenter` over the value template; otherwise a progress ring. The optional `SkeletonFeedViewStyle` (Extensions 8.1.0-dev.42 / Uno.Sdk 7.1.0-dev.59+) is not for lists with Retry (`references/feedview-skeleton.md`) | Placeholders shaped like the content, or a progress ring where the list will be |
| Empty | `NoneTemplate` | What is missing and the action that adds the first one |
| No match | `NoneTemplate` | The search or filter that matched nothing, and Clear |
| Error | `ErrorTemplate` | What failed, in the user's words, and Retry (`Refresh` through `ElementName`, as above) |

A list feed with no items arrives as `None` whether the table is empty or the search matched nothing, so the feed cannot tell the two apart. The model can: it holds the search term and the filters. `NoneTemplate` carries both blocks and shows one by the model's search state, read through `ElementName` like `Refresh`.

## Docs, for what this page does not cover

Use these when the sections above do not answer the question: search, then fetch only the section you need, with the `anchor` from the search result. A whole page stays in context for the rest of the session.

### Fetch the FeedView Documentation

Search for and fetch the FeedView documentation:

```
uno_platform_docs_search("MVUX FeedView control displaying async data templates")
```

Primary documentation pages:
- **FeedView Reference**: `external/uno.extensions/doc/Learn/Mvux/FeedView.md`
- **FeedView How-To**: `external/uno.extensions/doc/Learn/Mvux/Walkthrough/FeedView.howto.md`

Fetch the full reference page:

```
uno_platform_docs_fetch(sourcePath="external/uno.extensions/doc/Learn/Mvux/FeedView.md", anchor="…")
```

### For FeedView How-To Walkthroughs

For step-by-step implementation guidance:

```
uno_platform_docs_fetch(sourcePath="external/uno.extensions/doc/Learn/Mvux/Walkthrough/FeedView.howto.md", anchor="…")
```

This covers rendering `IFeed<T>`, `IState<T>`, customizing templates, and refresh behavior.

### For FeedView with Lists

If the user is displaying a collection feed, search for:

```
uno_platform_docs_search("MVUX FeedView list feed ListView collection display")
```

Key page:
- **ListFeed How-To**: `external/uno.extensions/doc/Learn/Mvux/Walkthrough/ListFeed.howto.md`

## Related Skills

- `references/feedview-skeleton.md` — Skeleton placeholders as the loading state
- `references/feed-basics.md` — Creating feeds
- `references/state-basics.md` — Creating mutable states
- `references/listfeed.md` — Reactive collections

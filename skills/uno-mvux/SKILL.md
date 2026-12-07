---
name: uno-mvux
description: "MVUX (Model-View-Update-eXtended) state management for Uno Platform apps: feeds, states, FeedView, commands, and partial record Models with generated ViewModels; IFeed<T>, IState<T>, IListFeed<T>, IListState<T>, selection, pagination, messaging, validation. Load it before writing, reviewing or debugging MVUX code, even when the answer seems known: what the source generator does is not guessable (which method parameters bind to states, why a generated command stays disabled, what the view can bind). Use whenever an Uno app that uses MVUX, or a new app with no pattern chosen yet, loads async data from a service or API, binds user input, shows loading/error/empty states, edits a collection, or needs a Model layer; when the project has <UnoFeatures>MVUX</UnoFeatures> or *Model records; when a command, button, feed or state misbehaves; or when the user compares MVUX with MVVM. Not for apps built on MVVM (<UnoFeatures>Mvvm</UnoFeatures>, CommunityToolkit.Mvvm, ObservableObject ViewModels): keep their pattern."
metadata:
  author: uno-platform
  category: mvux
---

# Uno MVUX

MVUX is the state-management pattern Uno Platform projects use instead of hand-written MVVM. A `partial record` Model exposes feeds and states; a source generator produces the bindable ViewModel. Generic agents get MVUX wrong in a handful of predictable ways (calling the deprecated `Update` alias, mutating a read-only feed, skipping key equality, dropping `partial` or the `Model` suffix). This skill exists to stop those mistakes and to route you to the detailed reference for the task at hand.

## Check the project's pattern first

Look at `<UnoFeatures>` in the app's project file before writing any presentation code.

- **`MVUX` is listed, or the project has `*Model` records:** use this skill.
- **`Mvvm` is listed, or ViewModels derive from `ObservableObject` or use `[ObservableProperty]`/`[RelayCommand]` (CommunityToolkit.Mvvm):** the app is MVVM. Keep writing CommunityToolkit.Mvvm ViewModels; do not add `MVUX`, convert ViewModels to Models, or mix the two in one app unless the user asks for a migration. The rest of this skill does not apply.
- **A new app with no pattern chosen:** MVUX is the default unless the user asks for MVVM.

## Workflow

1. Find the task in the topic map below and read the matching `references/*.md` file before writing code. Each reference is short and self-contained.
2. The reference answers the common case; the docs pages it names are for what it leaves out. Then search with `uno_platform_docs_search(...)` and fetch only the section you need: `uno_platform_docs_fetch(sourcePath="…", anchor="…")`, both values from a search result. A whole page is 2,000 to 6,000 tokens that stay in context for the rest of the session. Never pass a URL, `.html` link, or hand-built path.
3. Apply the critical rules below. They are the mistakes that compile-fail or silently break UI, so check the generated code (a build with `-p:EmitCompilerGeneratedFiles=true` that recompiles writes it to `obj/<Configuration>/<tfm>/generated/Uno.Extensions.Reactive.Generator/`, as `<Namespace>.<Model>.ViewModel.g.cs`; it is not on disk otherwise; with the app running, the Hot Reload status reports a Model that fails to compile) against them before finishing.

## Topic map

**Any list backed by a server or an API (anything a user scrolls or searches over remote data) must be a paginated list feed, and `references/pagination.md` must be read before writing it.** `references/listfeed.md` alone leads to loading every row into memory and searching on the client.

| Task | Read | Key APIs |
|------|------|----------|
| Explain MVUX, compare with MVVM, add MVUX to a project | `references/overview.md` | `<UnoFeatures>MVUX</UnoFeatures>`, `*Model` → `*ViewModel` |
| Design entities and Models | `references/records.md` | `partial record`, `IKeyEquatable<T>`, `[Key]`, `with` |
| Load a single async value from a service or API | `references/feed-basics.md` | `IFeed<T>`, `Feed.Async`, `Select`, `Where`, `Signal` |
| Load a local or small collection (server data: pagination below) | `references/listfeed.md` | `IListFeed<T>`, `ListFeed.Async`, `IImmutableList<T>` |
| Show a feed in XAML with loading, error, and empty UI | `references/feedview.md` | `mvux:FeedView`, `{Binding Data}`, `Refresh` |
| Skeleton placeholders while a FeedView loads or refreshes (app has Toolkit) | `references/feedview-skeleton.md` | `ProgressTemplate` + `utu:SkeletonPresenter`, `SkeletonFeedViewStyle`, `utu:Skeleton.PlaceholderCount` |
| Two-way bind user input, hold editable state | `references/state-basics.md` | `IState<T>`, `State.Value`, `UpdateAsync`, `ForEach` |
| Add, remove, or edit items in a list | `references/liststate.md` | `IListState<T>`, `AddAsync`, `RemoveAllAsync`, `UpdateAllAsync`, `UpdateItemAsync` |
| Bind a Button or other control to a Model method, including from a list item template; a one-click change with Undo | `references/commands.md` | public methods → `IAsyncCommand`, `[ImplicitCommands]`, `utu:AncestorBinding`, `State<T>.Empty` |
| Track the selected item or items of a list | `references/selection.md` | `.Selection(state)`, `IState<T>`, `IState<IImmutableList<T>>` |
| Any list over server or API data: infinite scroll, next links, search over remote data with a debounce, a stable sort | `references/pagination.md` | `ListFeed.PaginatedAsync`, `PaginatedByCursorAsync`, `SelectPaginatedByCursorAsync`, `PageResult` |
| Keep several pages in sync after create/update/delete | `references/messaging.md` | `IMessenger`, `EntityMessage<T>`, `.Observe(messenger, e => e.Id)` |
| Validate a form or draft, show field errors, block an invalid Save | `references/validation.md` | `UseValidation`, `AbstractValidator<T>`, `State.Validate`, command `.Validation`, `input:Validation.Errors`, `SetValidationAsync` |
| Show a page in any feed state without its real services, for a preview or a test; the `MOCK0001`–`MOCK0003` diagnostics | `references/mocking.md` | `Uno.HotTesting.Reactive`, `{Model}Mock`, `{Vm}Mock.Create`, `FeedMock`, `ListFeedMock` |

## Critical rules

These come up in nearly every MVUX task. Each reference repeats the ones it needs, but read them once here.

- **Models are `partial record` types with a `Model` suffix** (`MainModel`, `ProductsModel`). `partial record` is the convention; the generator gates on `partial` plus the `Model` suffix, so a `partial class` also generates. The generator emits `MainViewModel`; that generated type is what the page's `DataContext` receives. Services are injected through the record's constructor parameters.
- **Entities are records.** MVUX relies on immutability and value equality. Use `with` expressions to produce modified copies.
- **Feeds are read-only, states are writable.** `IFeed<T>` and `IListFeed<T>` have no `Update`/`Add`/`Remove`; calling them is a compile error. If code must mutate, the property must be `IState<T>` or `IListState<T>` (convert with `ListState.FromFeed(this, feed)`).
- **The mutation method is `UpdateAsync`, and it must be awaited.** `Update(updater, ct)` still exists on `IState<T>` and `IListState<T>`, but it is hidden (`EditorBrowsable(Never)`), documented as deprecated, and needs the token. Its `[Obsolete]` is compiled only into Debug builds of the library, so Release packages accept it without a warning and the official template's MAUI-embedding sample (`--sample --maui-embedding`) still writes `await Count.Update(x => ++x, ct)`. Prefer `await state.UpdateAsync(current => ...)`. On a list, edit one item with `UpdateAllAsync(predicate, updater)` or `UpdateItemAsync(item, updater)`; the hidden `UpdateAsync(predicate, updater, ct)` overload also still compiles, and the single-delegate `UpdateAsync` on `IListState<T>` receives the whole `IImmutableList<T>`.
- **Updaters are pure.** Derive the new value only from the `current` argument. Do not capture fields or perform side effects inside the lambda; MVUX applies it against a cached value and a non-pure updater gives unstable results. A `static` local function is the safest form.
- **List item types need key equality.** Any record used in `IListFeed<T>` or `IListState<T>` must implement `Uno.Extensions.Equality.IKeyEquatable<T>`, which is auto-generated for a `partial record` with an `Id` or `Key` property, or via `[Key]` (assembly-wide names via `[assembly: ImplicitKeys(...)]`). Without it, value equality still matches unchanged items, but an edited record becomes a remove plus an add (selection and animation continuity are lost), and the `UpdateAsync(T item)` / `UpdateItemAsync` overloads do not compile at all (CS0311, or CS0453 for `UpdateItemAsync` because overload resolution falls to its struct overload: they are constrained `where T : IKeyEquatable<T>`). Never invent a substitute interface such as `IHasKey<T>`.
- **Bind the Model surface with `{Binding}`, not `x:Bind`.** The templates, the docs, and Chefs all use `{Binding}`. `x:Bind` needs a typed property on the page for the generated ViewModel, and record-typed states are exposed as a generated `Bindable<Name>ViewModel` class with a private setter (opt out with `[Value]`; simple-typed states are plain properties). On Uno.Sdk 7.0.0-dev.77 any TwoWay `x:Bind` to a generated ViewModel member fails at build (UXAML0001 `Unable to find member`, even for an `int` state), and a public page property typed as the generated ViewModel fails with CS0400.
- **Bind a record's display property, never the record.** A record-typed state or property reaches the view as a generated `Bindable<Name>ViewModel`, so `Text="{Binding Account}"` shows that type's name. Bind `{Binding Account.Name}`, or expose a `string` feed for the text.
- **`FeedView` binds the feed, templates bind `Data`.** `Source="{Binding MyFeed}"` on the `FeedView`; inside its value template use `{Binding Data.Property}`. `FeedView` already exposes `Refresh`; do not create a refresh command. The value template can bind `{Binding Refresh}`, but `ErrorTemplate` and `ProgressTemplate` receive the exception and the progress flag as their DataContext, so a retry button there needs `Command="{Binding Refresh, ElementName=<feedViewName>}"`. With Toolkit 11.0.1 (Uno.Sdk 7.0 stable) or later, the `ProgressTemplate` is a `utu:SkeletonPresenter` over the keyed value template, not a progress ring and never hand-drawn rows; `SkeletonFeedViewStyle` (usable from Extensions 8.1.0-dev.42 / Uno.Sdk 7.1.0-dev.59) turns the error into a notice that fades, so a list does not use it, and no `FeedView` is wrapped in a `SkeletonView` (`references/feedview-skeleton.md`).
- **Any public method on the Model becomes a command.** A parameter receives a snapshot of a feed when its name matches an `IFeed<T>`/`IState<T>` property case-insensitively and its type is exactly `T` (exactly `IImmutableList<T>` for a list feed); a name match with any other type silently becomes the `CommandParameter`. A method becomes a command only with 0 or 1 non-feed parameters and 0 or 1 `CancellationToken`. Opt out with `[ImplicitCommands(false)]`.
- **Lists over server data are paginated.** Use a paginated list feed (`references/pagination.md`) and send search terms to the server; never load every row and filter on the client, and never keep one in-memory snapshot that every page filters. A dashboard's totals do not make any list load whole: a total, a count per filter or a signal is its own feed over a server count or aggregate (`uno-kiota`). That the environment holds few rows today is not a reason to do otherwise.
- **A tapped row is selection and more rows are pagination; neither is a code-behind handler.** Tap-to-show-details is `.Selection(state)` on the list feed with `SelectionMode="Single"` on the list (`references/selection.md`), not an `ItemClick`, `Tapped` or `SelectionChanged` handler in the page's `.xaml.cs`. Loading more rows on scroll is the paginated feed (`references/pagination.md`), not a scroll or "Load more" click handler. When the tap opens another page, the row is passed as navigation data: the `uno-navigation` skill, `references/data.md`.
- **Validate with MVUX validation, not hand-rolled error state.** `.Validation` on the Save command, and `State.Validate` on the draft when errors should show as the user types (`references/validation.md`). Uno's Input validation shows the errors on each bound input (`FeatureConfiguration.InputValidation.IsEnabled`, `input:Validation.Mode`, `input:Validation.Errors`); never write a control or feed that reads them, and never run the validator again. Messages are resource keys with no arguments, resolved by the localizer passed to MVUX. Save is bound to the command alone. The form's fields take the keyboard flow (Next, Done, dismiss) from the `uno-toolkit` skill, `references/input-extensions.md`.
- **Item templates reach the Model with `{utu:AncestorBinding AncestorType=Page, Path=DataContext.X}`**, not `ElementName` (`references/commands.md`).
- **Service methods take a `CancellationToken` and return `ValueTask<T>`** (`ValueTask<IImmutableList<T>>` for lists). `Feed.Async`/`ListFeed.Async` take an `AsyncFunc<T>` (`ValueTask<T>(CancellationToken)`), so such a method group passes directly; a `Task<T>` method needs a lambda: `Feed.Async(async ct => await Service.GetAsync(ct))`.

## Related skills

- `uno-navigation` for moving between pages and passing entities; MVUX Models are registered with `ViewMap`/`DataViewMap` there.
- `uno-toolkit` (`references/itemsrepeater-extensions.md`) when a paginated or selectable list is rendered with `ItemsRepeater` instead of `ListView`; `references/ancestor-binding.md` for commands inside item templates.
- `uno-kiota` for the API client a paginated feed calls, and for field rules read from server metadata.
- `uno-testing` to verify loading, error, and value states of a `FeedView` in a running app.
- `uno-platform` (`references/previews.md`) to show a mocked page in a Hot Design preview.

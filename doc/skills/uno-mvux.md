---
uid: Uno.PlatformStudio.Plugin.Skills.Mvux
---

# uno-mvux

[MVUX](xref:Uno.Extensions.Mvux.Overview) state management for Uno Platform apps: feeds, states, `FeedView`, commands, and partial record models with generated view models.

MVUX relies on a source generator, and what the generator does cannot be guessed: which method parameters bind to states, why a generated command stays disabled, what the view can bind to. The skill gives the agent those rules before it writes model code.

## When the agent loads it

In an app that uses MVUX, or a new app with no pattern chosen yet, when the app:

- loads data from a service or an API;
- binds user input or holds editable state;
- shows loading, error and empty states;
- edits a collection;
- has a command, button, feed or state that misbehaves.

It also loads when the project has `MVUX` in `<UnoFeatures>` or `*Model` records, and when you compare MVUX with MVVM.

It is not used in an app built on MVVM (`Mvvm` in `<UnoFeatures>`, CommunityToolkit.Mvvm view models). Those apps keep their pattern unless you ask for a migration.

## Topics

| Topic | The task |
|---|---|
| `overview` | Explain MVUX, compare it with MVVM, add MVUX to a project |
| `records` | Design entities and models as immutable records with keys |
| `feed-basics` | Load a single async value from a service or an API (`IFeed<T>`) |
| `listfeed` | Load a local or small collection (`IListFeed<T>`) |
| `feedview` | Show a feed in XAML with loading, error and empty UI (`FeedView`) |
| `feedview-skeleton` | Skeleton placeholders while a `FeedView` loads or refreshes |
| `state-basics` | Two-way bind user input and hold editable state (`IState<T>`) |
| `liststate` | Add, remove or edit items in a list (`IListState<T>`) |
| `commands` | Bind a button to a model method, including from a list item template; a one-click change with Undo |
| `selection` | Track the selected item or items of a list |
| `pagination` | Any list over server data: infinite scroll, next links, search with a debounce, a stable sort |
| `messaging` | Keep several pages in sync after a create, update or delete |
| `validation` | Validate a form, show field errors, block an invalid Save |
| `mocking` | Show a page in any feed state without its real services, for a preview or a test |

## Works with

- [`uno-navigation`](uno-navigation.md), to pass a selected item to a details page.
- [`uno-toolkit`](uno-toolkit.md), for skeleton loading and for binding from a list item to the page model.
- [`uno-kiota`](uno-kiota.md), for the API calls a feed loads from.

## Example prompts

```text
Load the orders from IOrderService and show a loading spinner, an error with Retry, and an empty message.
```

```text
The Search button never becomes enabled. Why?
```

```text
Make the product list load more rows as I scroll.
```

---
uid: Uno.PlatformStudio.Plugin.Skills.Navigation
---

# uno-navigation

[Uno.Extensions.Navigation](xref:Uno.Extensions.Navigation.Overview) for Uno Platform apps: route registration, region-based navigation, navigation from XAML and from code, passing data, dialogs, and app shell templates.

## When the agent loads it

Whenever an app needs a new page, a details or settings screen, a *go to* or *open* action, a back button, tabs, a sidebar, a hamburger menu, a drawer, an app shell, a modal, a popup, a confirmation dialog, a deep link, a login-to-home flow, or must pass an item or an ID to another page. It triggers even when you never say *navigation*.

The agent reads it before adding any page or wiring a click that changes the screen.

## Topics

| Topic | The task |
|---|---|
| `setup` | Add navigation to a project, configure the host, understand `Shell.xaml` |
| `routes` | Register pages and view models, nest routes (`ViewMap`, `DataViewMap`, `RouteMap`) |
| `xaml` | Navigate from a button, a list item or any control without code-behind (`Navigation.Request`) |
| `code` | Navigate from a view model, code-behind or a service (`INavigator`) |
| `data` | Pass an entity or an ID to a details page, return a result |
| `dialogs` | An alert, a confirmation, a modal or a flyout; a picker page that returns the chosen row |
| `qualifiers` | Clear the back stack after login, drop the current page, open a dialog by prefix |
| `regions` | Link a navigation control to a content area, nested regions |
| `tabbar` | A bottom-tab shell |
| `navigationview` | A sidebar or hamburger shell, with a Settings item |
| `section-details` | Open a details page inside a tab or sidebar section and go back to its list |
| `responsive-shell` | One shell for phone and desktop |
| `panel-visibility` | A content area that swaps views by visibility |
| `contentcontrol` | Swap content in one pane with no back stack |
| `troubleshooting` | A blank page, a route not found, back not working, data not arriving |

## Shell templates

Four topics are complete shells the agent starts from instead of assembling one:

| Topic | Shell |
|---|---|
| `shell-frame-template` | A linear app of one or two pages, with no tabs or sidebar |
| `shell-tabbar-template` | Bottom tabs, for three to five top-level pages. The default when the request does not say desktop or enterprise |
| `shell-navigationview-template` | A sidebar with `NavigationView`, for more than five pages, desktop, admin or dashboard apps |
| `shell-responsive-template` | Bottom tabs in a narrow window, a sidebar in a wide one |

## Works with

- [`uno-toolkit`](uno-toolkit.md), for `TabBar` and `NavigationBar`.
- [`uno-mvux`](uno-mvux.md), for the model a page is bound to and the selection that opens a details page.
- [`uno-authentication`](uno-authentication.md), for the start page by sign-in state.

## Example prompts

```text
Add a details page that opens when I tap a product in the list.
```

```text
Give the app a bottom tab bar with Home, Search and Profile.
```

```text
Ask for confirmation before deleting an order.
```

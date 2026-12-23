---
uid: Uno.PlatformStudio.Plugin.Skills.Testing
---

# uno-testing

Checking a running Uno Platform app through the Uno App MCP: start the app, read its visual tree, find elements, click, type, press keys, scroll, drive navigation flows, take screenshots, and assert on what the app shows.

This is what lets an agent confirm a change in the real app instead of assuming it from the code.

## When the agent loads it

Whenever you say *check that*, *verify*, *test the UI*, *does it render*, *click through*, *make sure the button works*, *take a screenshot* or *why is X not visible*, or ask for end-to-end or visual regression testing.

The agent also loads it after any UI change it made, when the App MCP tools are available, and when you ask for tests that live in the app and run inside it (Hot Testing).

## Topics

| Topic | Covers |
|---|---|
| `ui` | The tool catalogue, parameters and lifecycle, and the four base test patterns: click, form, navigation, visual regression |
| `assertions` | Assertion patterns: page loaded, button state, text, list counts, dialogs, validation errors, navigation, wait and retry loops, failure diagnostics |
| `INTERACTION-PATTERNS` | Interaction recipes: text entry and clearing, keyboard navigation, lists and multi-select, `ComboBox`, sliders, dialogs, scrolling, context menus |
| `VISUAL-TREE-GUIDE` | Reading the visual-tree snapshot, strategies for finding an element, recycled list items |
| `availability` | App MCP health problems, missing app tools, the license tiers and what to use instead of a tool your license does not include |
| `without-app-mcp` | Release builds, CI, or no App MCP: finding, acting and asserting through Windows UI Automation and Android `uiautomator` |
| `hot-testing` | Tests written inside the app: turning on the `HotTesting` feature and the Uno.Sdk version it needs, the tests folder, choosing a control or app test, control tests |
| `hot-testing-app` | Hot Testing app tests: starting the whole app, acting on it as a user does, clearing its static state, replacing a service for one run |
| `page-check` | A pass over every screen of a desktop app, per language and window width: text cut off, overlaps, unnamed controls, resource keys on screen, with a screenshot and the strings of each screen |

## Requirements

- **Debug builds:** the [Uno App MCP](../mcp-servers.md), on desktop (Windows, macOS, Linux), WebAssembly, iOS and Android.
- **Release builds, or no App MCP:** the platform accessibility tree, on Windows and Android.
- **Anything else:** a static review of the XAML and code, reported as unverified.

Some App MCP tools depend on your Uno Platform license. See the tool lists in [The Uno Platform MCPs](xref:Uno.Features.Uno.MCPs#app-mcp-tools).

The checks are far more reliable when every control has an automation id, which the [`uno-build-app`](uno-build-app.md) workflow adds as it writes each page.

## Works with

- [`uno-mvux`](uno-mvux.md), for what the loading, error and value states of a `FeedView` should contain.
- [`uno-navigation`](uno-navigation.md), for the routes a navigation test should land on.
- [`uno-toolkit`](uno-toolkit.md), for the control types that appear in the visual tree.

## Example prompts

```text
Check that the login form shows an error on bad credentials.
```

```text
Click through the checkout flow and take a screenshot of each step.
```

```text
Go through every screen in French at 400 pixels wide and tell me where text is cut off.
```

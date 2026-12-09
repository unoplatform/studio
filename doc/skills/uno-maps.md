---
uid: Uno.PlatformStudio.Plugin.Skills.Maps
---

# uno-maps

Interactive maps for Uno Platform apps with Mapsui, the map package that runs on every Uno Platform target: tile layers, pins, routes, areas and the user's location.

The skill covers the Uno.Sdk versions Mapsui builds on, installation, pins bound to MVUX feeds, taps that run a model command, centering and framing, coordinate projection, the OpenStreetMap tile rules and attribution, keyed tile providers, and pin colors from the theme.

## When the agent loads it

Whenever an app shows places: a store or station locator, delivery or fleet tracking, a route planner, listings on a map, a location picker. It triggers even when you only say *show them on a map* or *near me*.

It also loads to fix a Mapsui map: pins stacked at one spot or in the ocean, no tiles, an empty map, a tap that does nothing. The agent reads it before adding a map package.

## Topics

| Topic | The task |
|---|---|
| `install` | Which package, which Uno.Sdk versions and platforms, installing with central package management, the SkiaSharp version conflict, the look-alike packages to avoid |
| `pins-from-feeds` | Pins from an MVUX feed, a tap that selects a pin, refresh, a map inside a `FeedView` |
| `map-basics` | Center and zoom, frame all pins, convert longitude and latitude to map coordinates, a route line, a shaded area, labels, the user's location |
| `tiles-and-colors` | The OpenStreetMap use policy, user agent and attribution, a keyed tile provider, WebAssembly CORS, pin and route colors in light and dark |

## Works with

- [`uno-mvux`](uno-mvux.md), for the feed the pins are built from and the command a tap runs.
- [`uno-themes`](uno-themes.md), for the color keys the pins are painted with.
- [`uno-kiota`](uno-kiota.md), when the places come from a web API.
- [`uno-testing`](uno-testing.md), to confirm the tiles, the pins and the tap in the running app.

## Example prompts

```text
Add a store locator that shows our stores as pins and opens the store details on a tap.
```

```text
All the pins are in the ocean off Africa. Fix the map.
```

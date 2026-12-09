---
uid: Uno.PlatformStudio.Plugin.Skills.Charts
---

# uno-charts

Charts for Uno Platform apps with the third-party packages that run on Uno Platform: LiveCharts2 for line, column, area, pie, donut, gauge, scatter, stacked and financial charts, and ScottPlot for large signals.

The skill covers which package to pick, the Uno.Sdk versions each one runs on, installation, binding series to MVUX feeds, sizing a chart in a card, axes and labels, and colors from the theme in light and dark mode.

## When the agent loads it

Whenever an app shows numbers as a picture: a dashboard, a KPI tile, a trend, a sparkline, a report, an analytics or metrics page, sales by month, spend by category, a histogram. It triggers even when you only say *show how it changed over time* or *visualize the data*.

The agent reads it before adding a chart package, and before drawing a chart by hand.

## Topics

| Topic | The task |
|---|---|
| `install` | Which package, which Uno.Sdk versions and platforms, installing with central package management, the look-alike packages to avoid, WebAssembly |
| `livecharts` | A line, column, area, pie, donut, gauge, scatter or stacked chart bound to an MVUX feed; legend, tooltips, live updates |
| `axes` | Category labels, value formats, a date axis for daily or weekly data, values printed on bars |
| `layout` | A chart that is empty, a sliver or 100 pixels wide; a chart in a card, a KPI tile or a dashboard grid |
| `scottplot` | A signal, scientific or scatter plot with thousands of points, drawn from code |
| `theme-colors` | Series colors from a chart palette, axis and label colors from the theme, both following a light and dark switch |

## Works with

- [`uno-mvux`](uno-mvux.md), for the feeds a chart is built from.
- [`uno-toolkit`](uno-toolkit.md), for the card or tile a chart sits in.
- [`uno-themes`](uno-themes.md), for the color keys a chart is painted with.
- [`uno-kiota`](uno-kiota.md), when the numbers come from a web API.
- [`uno-testing`](uno-testing.md), to confirm each chart rendered its data, in light and dark.

## Example prompts

```text
Show monthly spending as a column chart on the dashboard.
```

```text
The chart on the orders page is empty. Why?
```

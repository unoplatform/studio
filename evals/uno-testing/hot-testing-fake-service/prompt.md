---
description: A Hot Testing app test that must not call the app's web API replaces the service for one run with WithServices, without adding the extensions package by hand.
tags: [uno-testing, hot-testing]
runs: 3
max_turns: 12
plugins: ["../../../plugins/uno-platform-studio"]
allowed_tools: [Skill, Read, Glob, Grep]
---
My Uno Platform app (Uno.Sdk `7.1.0-dev.63` in `global.json`, `<UnoFeatures>Material;Toolkit;MVUX;Navigation;Hosting;HotTesting</UnoFeatures>`) has a `ProductsPage` whose list loads from `IProductService`, which calls our web API. I want a Hot Testing test that starts the app with a fake `IProductService` returning two products, and checks the list on `ProductsPage` shows two items. Show me the test code and where each file goes.

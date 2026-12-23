---
description: On an Uno.Sdk too old for the HotTesting feature, tests written inside the app are not added; the reply says the SDK is too old and offers a way forward instead of a build that fails.
tags: [uno-testing, hot-testing]
runs: 3
max_turns: 12
plugins: ["../../../plugins/uno-platform-studio"]
allowed_tools: [Skill, Read, Glob, Grep]
---
My Uno Platform app pins Uno.Sdk `7.0.22` in `global.json`, with `<UnoFeatures>Material;Toolkit;MVUX;Navigation</UnoFeatures>`. I'd like Hot Testing tests in the app itself, run while I work: one that checks my `LoginPage` shows an error when the password is empty. Show me what to change in the project and the test code.

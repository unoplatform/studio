---
description: Skeleton loading for an MVUX list is a SkeletonPresenter over the value template in the FeedView's ProgressTemplate, not SkeletonFeedViewStyle, a SkeletonView around the FeedView, or hand-drawn bars, and the error state keeps its Retry.
tags: [uno-mvux, feedview, skeleton]
runs: 3
max_turns: 10
plugins: ["../../../plugins/uno-platform-studio"]
allowed_tools: [Skill, Read, Glob, Grep]
---
My Uno Platform app uses MVUX with the Material theme and Uno Toolkit. The Orders page's model exposes `Orders`, a list loaded from an orders service, shown in a FeedView with a ListView (each row: customer name, order number, total). Instead of the spinner while it loads, I want gray shimmering placeholders shaped like the order rows, the skeleton loading you see in modern apps. It still needs an empty state and an error state with Retry. Show the XAML.

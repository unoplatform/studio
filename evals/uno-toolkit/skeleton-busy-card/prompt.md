---
description: Skeleton placeholders over live content are a Toolkit SkeletonView wrapping the real layout with IsLoading bound, not hand-drawn gray bars or a SkeletonView left at its IsLoading default.
tags: [uno-toolkit, skeleton]
runs: 3
max_turns: 10
plugins: ["../../../plugins/uno-platform-studio"]
allowed_tools: [Skill, Read, Glob, Grep]
---
In my Uno Platform app (Material theme with Uno Toolkit, MVVM with CommunityToolkit.Mvvm) the profile page's view model has an `IsLoading` bool plus the user's `Name`, `JobTitle` and `AvatarUrl`, loaded when the page opens. While it loads, the header card (round avatar, name, job title) should show shimmering gray placeholders in the shape of the content instead of a spinner. What's the XAML for the card?

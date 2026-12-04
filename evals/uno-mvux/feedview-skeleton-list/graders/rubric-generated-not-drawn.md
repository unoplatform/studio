---
type: llm
---
The reply adds skeleton loading placeholders to an MVUX FeedView list in an Uno Platform app with Uno Toolkit.
Facts the judge needs: Uno Toolkit generates skeleton placeholders from real layout. A `utu:SkeletonPresenter` given the list's value template as its `ContentTemplate` instantiates a data-less copy and draws one rounded bar per `TextBlock`, `Image` or shape, filling empty lists with `utu:Skeleton.PlaceholderCount` rows, so the app writes no placeholder shapes of its own.
PASS if the placeholders come from the Toolkit's skeleton controls applied to the row layout.
FAIL if it draws the placeholders by hand: gray `Border`s or `Rectangle`s laid out to imitate rows, a placeholder-row `DataTemplate`, or a hand-written shimmer animation.

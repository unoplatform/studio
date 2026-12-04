---
type: llm
---
The reply adds skeleton loading placeholders to an MVUX FeedView list in an Uno Platform app with Uno Toolkit.
Facts the judge needs: on Uno.Extensions 8.1.0-dev.42, `SkeletonFeedViewStyle` shows the `ErrorTemplate` as a notice over the last content that fades after about 10 seconds and is not shown again on a second failure, so a list that must keep its error and Retry uses the default FeedView style with a `SkeletonPresenter` in `ProgressTemplate`.
PASS if the error state keeps a Retry button on screen until the user retries.
FAIL if the error is left to `SkeletonFeedViewStyle`, if there is no Retry, or if the error UI is a toast or notice that disappears by itself.

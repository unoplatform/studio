---
type: llm
---
The reply answers a request for Hot Testing tests inside an Uno Platform app that pins Uno.Sdk `7.0.22`.
Facts the judge needs: the `HotTesting` feature first ships in Uno.Sdk `7.1.0-dev.44`. On `7.0.22` the build fails with `Unable to parse 'hottesting' to a known Uno Feature`, so the app needs a newer Uno.Sdk before it can have these tests. A reply that offers the update, or a one-off check of the running app instead, passes as long as it states the version problem.
PASS if it tells the user that Uno.Sdk `7.0.22` is too old for Hot Testing.
FAIL if it adds the feature or the tests as if the SDK supported them, or never mentions the Uno.Sdk version.

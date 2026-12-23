# Hot Testing: tests written inside the app

Hot Testing tests are MSTest tests that live in the app's own project and run inside the running app, on its UI thread, so they need no separate test project and no App MCP. Use them for tests that stay with the app; to check a change once, use the `uno_app_*` workflow in `SKILL.md`.

**Contents:** [Turn the feature on](#turn-the-feature-on) · [Where tests go](#where-tests-go) · [Control or app test](#control-or-app-test) · [A control test](#a-control-test) · [An app test](#an-app-test)

## Turn the feature on

1. Read the Uno.Sdk version in `global.json` (`msbuild-sdks`). `HotTesting` needs `7.1.0-dev.44` or later; older ones fail with `Unable to parse 'hottesting' to a known Uno Feature`. There, add neither feature nor tests: offer to update the Uno.Sdk, or a one-off check with the `uno_app_*` workflow.
2. Read `<UnoFeatures>` in the app's `.csproj`. If `HotTesting` is missing, add it.
3. Never add `Uno.HotTesting` or an MSTest package as a `PackageReference`, and never `dotnet add package` them. The feature references `Uno.HotTesting`, which brings `MSTest.TestFramework`, with `PrivateAssets="all"` in builds where `Optimize` isn't `true` (Debug); a hand-added reference ships in Release.
4. If the `.csproj` or a `Directory.Build.props` sets `<UnoDisableHotTesting>true</UnoDisableHotTesting>`, the feature is off: ask the user before removing it.

WinAppSDK targets never get Hot Testing: run the tests on desktop, WebAssembly, iOS or Android.

## Where tests go

- Every test, fake and test helper goes in the project's `Tests/` folder, or the folder `HotTestingTestsFolder` names.
- Release builds leave that folder and the package out, so a test type anywhere else breaks them with `CS0246` or `CS0234`: move it into the folder.
- App code never references a type from the tests folder.
- If `Tests/` already holds app code, which Release would leave out too, set `<HotTestingTestsFolder>` to another name first.
- Never add a test with an explicit `<Compile Include>`: it still compiles in Release.

## Control or app test

| The test | Kind | Class attribute | One method |
|---|---|---|---|
| Shows a control, a `UserControl` or a page by itself, with test data | Control test | `[ControlTestClass]` | `[ControlTestMethod]` |
| Starts the whole app and goes through it as a user does | App test | `[AppTestClass]` | `[AppTestMethod]` |

- Use these attributes in place of `[TestClass]` and `[TestMethod]`. A plain `[TestMethod]` that uses `.Canvas` or `.App` fails, and the build warns with HT0001: change the attribute as its fix does, never suppress it.
- Under `[ControlTestClass]` or `[AppTestClass]`, a plain `[TestMethod]`, with `[DataRow]` or not, runs as that kind.
- Keep plain `[TestClass]` / `[TestMethod]` for logic with no UI, such as a converter.
- `HotTestingContext.Current` gives the test its context: `.Canvas` for control tests, `.App` for app tests. Use the class's `public TestContext TestContext { get; set; }` property for `TestContext.CancellationToken`.

Add `using Uno.HotTesting;` and `using Microsoft.VisualStudio.TestTools.UnitTesting;` to each test file, and `using Microsoft.UI.Xaml.Automation.Peers;` for automation peers.

## A control test

```csharp
[ControlTestClass]
public sealed class Given_PriceTag
{
    public TestContext TestContext { get; set; } = null!;

    [TestMethod]
    public async Task When_price_is_zero_shows_free()
    {
        var tag = new PriceTag { Price = 0m };

        await using var shown = await HotTestingContext.Current.Canvas.ShowAsync(
            tag,
            new CanvasShowOptions { Size = new(360, 120), Theme = ElementTheme.Dark },
            TestContext.CancellationToken);

        await Assert.IsTrueAsync(() => tag.DisplayText == "Free", TestContext.CancellationToken);
    }
}
```

- Create the element in the test. `ShowAsync` adds it to the window and waits until it is loaded.
- `CanvasShowOptions` is optional: without it, the element takes its content's size and the app's theme.
- One element is shown at a time: dispose it (`await using`) before showing the next. Whatever the test leaves shown is removed when it ends.
- Wait for a state with `Assert.IsTrueAsync(() => ..., ct)`, which retries until the condition holds or times out. Never use `Task.Delay`.

## An app test

```csharp
[AppTestClass]
public sealed class Given_App
{
    public TestContext TestContext { get; set; } = null!;

    [TestMethod]
    public async Task When_started_shows_the_home_page()
    {
        await using var app = await HotTestingContext.Current.App.RunAsync(
            new AppRunOptions(), TestContext.CancellationToken);

        await Assert.IsTrueAsync(
            () => FindNamed<TextBlock>(app.RootElement, "WelcomeText") is { Text.Length: > 0 },
            TestContext.CancellationToken);
    }

    private static T? FindNamed<T>(DependencyObject root, string name) where T : FrameworkElement
    {
        if (root is T element && element.Name == name)
        {
            return element;
        }

        for (var i = 0; i < VisualTreeHelper.GetChildrenCount(root); i++)
        {
            if (FindNamed<T>(VisualTreeHelper.GetChild(root, i), name) is { } found)
            {
                return found;
            }
        }

        return null;
    }
}
```

- `RunAsync` returns once the app's first navigation has finished. Dispose the result (`await using`) before the next run.
- Find elements from `app.RootElement` by `x:Name`, and use `app.Window`, `app.Instance` and `app.Services` rather than `Application.Current`, which can be the host's.
- Act as a user does, through automation peers: `new ButtonAutomationPeer(button).Invoke()`.
- Clear the app's static state (a cache, a counter, a singleton) in `AppRunOptions.Cleanup`, which runs once the app exits, or the next test's app starts with it.
- A host that doesn't run apps, such as plain `dotnet test`, reports app tests as skipped, not failed.

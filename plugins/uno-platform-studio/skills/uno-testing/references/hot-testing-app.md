# Hot Testing: app tests

An app test starts the whole app inside the tool hosting it and goes through it as a user does. Turn the feature on, place the file and add the `using`s as `references/hot-testing.md` says first.

**Contents:** [An app test](#an-app-test) · [Replace a service](#replace-a-service)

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

## Replace a service

When a test must not reach the app's real services, such as a web API or storage, replace them for one run:

```csharp
await using var app = await HotTestingContext.Current.App.RunAsync(
    new AppRunOptions().WithServices(services =>
        services.Replace(ServiceDescriptor.Singleton<IProductService, FakeProductService>())),
    TestContext.CancellationToken);
```

- `WithServices` comes from `Uno.HotTesting.Extensions`, which the Uno.Sdk adds from `7.1.0-dev.54` when `<UnoFeatures>` has `Hosting` or `Extensions`. On an older Uno.Sdk, or with neither feature, it doesn't exist: never add the package by hand. Fake the service in a control test instead, which sets the page's data itself.
- It runs after the app's own registrations, so `Replace` wins whether the app used `AddSingleton` or `TryAddSingleton`.
- `WithEnvironment("Staging")` picks the host environment. `WithAppConfiguration(config => config.AddInMemoryCollection(...))` adds settings that win over the app's. Each returns new options: chain them.
- Add `using Microsoft.Extensions.DependencyInjection;` and `using Microsoft.Extensions.DependencyInjection.Extensions;` for `Replace`. The fake goes in the tests folder too.

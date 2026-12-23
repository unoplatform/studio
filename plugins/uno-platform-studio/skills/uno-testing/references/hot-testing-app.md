# Hot Testing: app tests

An app test starts the whole app inside the tool hosting it and goes through it as a user does. Turn the feature on, place the file and add the `using`s as `references/hot-testing.md` says first.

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

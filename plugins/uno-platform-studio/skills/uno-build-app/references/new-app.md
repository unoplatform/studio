# New App

Defaults for a new app when the brief does not say otherwise. Explicit choices from the developer always win. Do not ask the developer to choose an architecture; these defaults are the answer unless they have already given a different one. A brief that leaves the architecture open, or says it is yours to choose, gets this stack. App size, effort and how complex MVUX or regions look are not reasons to choose another: hand-written view models and a navigator are more code than the template has already wired.

## Default stack

- **Presentation**: MVUX. Each page's state is a `<Name>Model` of feeds, states and commands (`IFeed`, `IState`, `IListFeed`), not a view model written by hand with `INotifyPropertyChanged`.
- **Navigation**: Uno.Extensions Navigation (routes, navigation data, dialog results as needed). Pages change through `RegisterRoutes`, `INavigator` and `uen:Navigation.Request`, and tabs or a sidebar are regions, not a navigator or page stack written by hand. A visibility region keeps each tab's page in the visual tree, so its state survives switching tabs.
- **Theme**: follow the supplied design. With no design, the Simple theme with the template's Toolkit controls. See [design.md](design.md), and read it before the first page's XAML (the skill's rule 12): colours, sizes and a typeface from the brief go into the theme, per [design-values.md](design-values.md), never onto a page.
- **Targets**: Skia Desktop (Windows, Linux, macOS), WebAssembly, Android and iOS, using the template's target structure. Never narrow the targets to the workloads installed on this machine; report the ones you could not build or run instead. When the brief names its targets, those are the targets: pass them to the template with `-platforms` (see *Scaffold*).
- **Scope**: the client app. Integrate existing backend contracts. Propose missing backend work separately; do not create server projects or provision services unless asked.

## Scaffold

Check that the templates are installed:

```bash
dotnet new list unoapp
```

If `unoapp` is missing, the fix is `dotnet new install Uno.Templates`. Installing it changes the developer's machine, so follow the host's approval policy: run it if installs are allowed, otherwise give the developer the command. `uno-check` also reports missing templates and workloads.

Create the app:

```bash
dotnet new unoapp -preset recommended -presentation mvux -theme simple -tests unit -o <AppName>
```

- `<AppName>` is a valid C# identifier in PascalCase, derived from the brief.
- Pass `-theme` explicitly even though Simple is the preset default, so a change to the preset cannot change the app.
- `-tests unit` adds an NUnit test project. The recommended preset does not add one by default.
- `-auth` adds sign-in: `custom` (the app's own login API), `msal` (Microsoft Entra ID), `oidc` (an OpenID Connect provider) or `Web` (a backend that redirects back with tokens). Pass it only when the brief has users signing in, then load the `uno-authentication` skill: the generated code has gaps that skill lists.
- `-server` adds an ASP.NET Core backend project, its OpenAPI document and a generated Kiota client for it. Pass it only when the brief has the app own its backend. Whenever the app calls a web API, with or without `-server`, load the `uno-kiota` skill: the generated client calls `https://localhost:5002` in Release builds until that skill's fixes are applied.
- `-platforms` sets the targets: `android`, `ios`, `wasm`, `desktop` (Skia Desktop: Windows, macOS, Linux) and `windows` (WinAppSDK). Pass it only when the brief names its targets, for example `-platforms android desktop`. Without it the template uses the default list above. Never use it to drop a target whose workload is missing.
- **A specific Uno.Sdk**, when the brief or a skill page needs a newer one than the installed template scaffolds: set `msbuild-sdks` → `Uno.Sdk` in the generated `global.json`, then restore. The template's version doesn't have to match. Confirm it with `dotnet msbuild <AppName>/<AppName>.csproj -getProperty:UnoSdkVersion`; the Uno.Sdk is an MSBuild SDK, not a package in `obj/project.assets.json`.
- Then apply the skill's rule 10 to the generated `App.xaml.cs`: `MainWindow.UseStudio(showHotReloadIndicator: false, launchHotDesignOnStart: false);`, still under `#if DEBUG`.
- Make the scaffold the app's own now, before it first runs. These three are part of creating the app, not of finishing it:
  - **Identity**, in the `.csproj`: `ApplicationTitle` is the name as people read it, `Description` one sentence on what the app does, `ApplicationId` and `ApplicationPublisher` the owner's from the brief. When the brief names no owner, keep the template's `com.companyname.<app>` and report it as a placeholder. Changing the id after the app has run on a device installs a second app.
  - **Icon and splash screen**: `Assets/Icons/icon.svg`, `Assets/Icons/icon_foreground.svg` and `Assets/Splash/splash_screen.svg` hold the Uno Platform logo. Replace all three in place, same file names and canvas sizes, with the supplied artwork, or with a plain mark (the app's initial on its primary colour) that the report lists as a placeholder.
  - **Unhandled exceptions reach the app's log.** The handler Uno Platform generates writes to the debugger output only. Add this to the `App` constructor:

    ```csharp
    UnhandledException += (_, e) =>
        Host?.Services.GetService<ILogger<App>>()?.LogError(e.Exception, "Unhandled exception: {Message}", e.Message);
    ```

  [finish.md](finish.md) has the detail on each, and the rest of the list to go through before the report.

`-tests unit` also adds a plain `net10.0` target, which is not a platform: it lets the test project reference the app. Keep it. Check what the template generated rather than assuming a target or feature list; the features it sets up are the default stack above.

**Baseline.** Before writing app source, build each target in scope once and run the template's tests. Record what already fails or warns as pre-existing, for example a sample test that fails on this template version. Attribute later failures against that record, and do not drop a target or change build properties to hide one.

Start from these features. Add another `UnoFeatures` entry or package only when a concrete feature needs it, say why in the report, and follow the approval policy. Once the developer has approved a kind of addition, do not ask again for the same kind.

Keep what the template sets up: every `UnoFeatures` entry, and the host builder, service registration and `RegisterRoutes` in `App.xaml.cs`. They are the default stack above. Delete the sample pages, models and endpoints you replace, never the features or the wiring. Removing `MVUX`, `Navigation`, `Hosting` or `Toolkit` changes the app's architecture, which takes an explicit instruction from the developer; a brief that leaves the architecture open is not one. Keeping the features while writing your own view models or navigator is not the default stack either. To change targets after scaffolding, edit `TargetFrameworks` and nothing else.

## Where things go

The template already creates `Presentation/`, `Models/` and `Services/`. One project is enough unless there is a stated complexity, reuse or testing need for more.

| Concern | Where | Rule |
|---|---|---|
| Views | `Presentation/<Name>Page.xaml` | Render state and forward actions. No storage, no network. No colour, font-size or template literal. Code-behind holds no layout, paging or selection logic |
| Presentation state | `Presentation/<Name>Model.cs` | MVUX feeds, states and commands. Coordinates services. Load `uno-mvux` and read `references/overview.md` first |
| Business rules | UI-independent classes, for example under `Models/` | No reference to views or `Microsoft.UI.Xaml` types |
| Storage, network, platform | Interfaces and implementations under `Services/`, registered in the host builder in `App.xaml.cs` | Injected into models |
| Routes | `RegisterRoutes` in `App.xaml.cs` | Load `uno-navigation` and read `references/setup.md` and `references/routes.md` |
| Settings the user changes | A configuration section written through `IWritableOptions<T>` from the `Configuration` feature | See the [writable configuration how-to](https://platform.uno/docs/articles/external/uno.extensions/doc/Learn/Walkthrough/WritableConfiguration.howto.html). A setting does not justify a database |
| JSON the app reads or writes itself | An injected `ISerializer<T>`, its type registered in the host builder: `.UseSerialization(services => services.AddJsonTypeInfo(AppJsonContext.Default.Settings))`, from a source-generated `JsonSerializerContext` | Not `JsonSerializer` called directly: the reflection-based overloads can fail in a trimmed Release build. See [finish.md](finish.md) |

Add an interface, service or module only for a concrete benefit: isolation for tests, reuse, lifetime, a platform difference. Not for symmetry, and not one interface per class by convention.

## Blueprint

Before the first feature, fill in [../assets/blueprint.template.md](../assets/blueprint.template.md). Put it where the repository keeps design docs, or `docs/architecture.md` if there is no convention. It is plain Markdown, proportional to the app: a two-page app gets a short one. It has no approval gate; write it and continue. Keep it current.

The blueprint must name the owner and the observation and mutation path of every shared entity, session, preference and cross-page selection. Drafts and caches say how they commit, refresh or invalidate. Shared state does not imply a single global store.

## First feature

Choose a first journey that crosses the app's risky boundaries: persistence, a shared entity edited on two pages, an integration. Not the easiest static page. Implement it through view, state, rules, service, persistence and a test, build once, start the app and exercise it (later edits go through Hot Reload status, the running-app rule), and only then repeat its pattern.

## Prototypes

If the developer asks for a prototype, scope narrows explicitly: say what is simulated. Persistence and integrations that are faked are still listed as gaps in the report.

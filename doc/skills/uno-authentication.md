---
uid: Uno.PlatformStudio.Plugin.Skills.Authentication
---

# uno-authentication

Sign-in for Uno Platform apps with [Uno.Extensions.Authentication](xref:Uno.Extensions.Authentication.Overview): the providers, the login and logout navigation flow, and the access token added to API calls.

The skill keeps an agent from writing its own authentication service or token storage when the platform already provides them.

## When the agent loads it

Whenever an app needs a login page, sign-in, sign-out, user accounts, a session that survives restarts, tokens or bearer headers on API calls, protected pages, or sign-in with Microsoft, Google, Auth0, Keycloak or IdentityServer. It triggers even when the request only says *users must log in*.

It also loads when the project lists `Authentication`, `AuthenticationMsal` or `AuthenticationOidc` in `<UnoFeatures>`.

## Topics

| Topic | The task |
|---|---|
| `custom` | Username and password, or an API key, checked against the app's own backend; a local check for a prototype |
| `msal` | Sign in with Microsoft Entra ID, Microsoft accounts or Azure AD B2C |
| `msal-platforms` | MSAL per platform: redirect URIs, the Android activity, the iOS URL scheme and keychain, the WebAssembly registration |
| `oidc` | Any OpenID Connect provider: IdentityServer, Keycloak, Auth0, Okta |
| `oidc-platforms` | The OpenID Connect redirect per platform: Android, iOS, WebAssembly |
| `oidc-desktop` | OpenID Connect or web sign-in on the desktop target: the loopback redirect and the version that supports it |
| `web` | A backend that redirects back with tokens in the URL: custom OAuth, social login |
| `flow` | The start page by sign-in state, the login page, logout, an expired session, optional sign-in |
| `http` | The access token on Refit and Kiota calls, the refresh on a 401, cookies, reading tokens and claims |

## Works with

- [`uno-navigation`](uno-navigation.md), for the routes and for clearing the back stack after login.
- [`uno-mvux`](uno-mvux.md), for the login model's states and commands.
- [`uno-kiota`](uno-kiota.md), for the API client the token is added to.
- [`uno-testing`](uno-testing.md), to exercise sign-in, logout and the expired-session path in the running app.

## Example prompts

```text
Users must log in with their email and password against our API before they see the home page.
```

```text
Add sign-in with Microsoft Entra ID.
```

```text
After logout, Back still shows the previous page. Fix it.
```

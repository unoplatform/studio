---
uid: Uno.PlatformStudio.Plugin.Skills.Kiota
---

# uno-kiota

Typed REST API clients for Uno Platform apps with Uno.Extensions.Http.Kiota: generating a client from an OpenAPI document with the Kiota CLI, registering it, setting the endpoint per environment, and calling it. It also covers OData services, with a page of specifics for Dataverse.

For the HTTP extensions themselves, see [Uno.Extensions Http](xref:Uno.Extensions.Http.Overview).

## When the agent loads it

Whenever an app calls a web API, loads data from a backend or from the template's server project, consumes an OpenAPI, Swagger or OData service, or needs a generated HTTP client. It triggers even when the request only says *get the data from our API*.

It also loads when the project lists `HttpKiota` in `<UnoFeatures>` or has a `Content/Client` folder.

## Topics

| Topic | The task |
|---|---|
| `generate` | Install the Kiota CLI, generate a client from a spec file or a running server, regenerate after an API change, limit the generated paths |
| `register` | Register the client, its base URL per environment, the configuration section name, default headers and timeout, several APIs |
| `calling` | Call the API: path and query parameters, bodies, per-request headers, errors, retries, cancellation, feeding MVUX |
| `content-types` | An operation with plain text, form, multipart or problem-details content |
| `odata` | An OData service: generate a scoped client from its schema, probe the query options it really supports |
| `odata-calling` | Call an OData service: paging, counts, totals per group, filter and search, get by key, errors |
| `odata-writing` | Write to an OData service: create, update only what changed, clear a value, set or clear a lookup, delete, etags and upserts |
| `dataverse` | A Dataverse, Dynamics 365 or Power Apps service: field rules, forms, views, option labels, formatted values, lookups, money, status |
| `testing` | Service tests of every operation through the app's registration, against the server in-process |
| `mock-data` | Mock data written from the spec's schemas and served in Debug in place of the network, with a test that holds it to the generated models |

## Works with

- [`uno-authentication`](uno-authentication.md), for sign-in and the token added to Kiota calls.
- [`uno-mvux`](uno-mvux.md), for the feeds and states that load data through the client.
- [`uno-testing`](uno-testing.md), to exercise the running app against the API.

## Example prompts

```text
Generate a client for the API described in openapi.json and list the customers on the home page.
```

```text
The Release build still calls localhost. Fix the API URL.
```

```text
Connect the app to our Dataverse environment and show the accounts table.
```

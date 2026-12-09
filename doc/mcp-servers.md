---
uid: Uno.PlatformStudio.Plugin.Mcp
---

# Uno MCP servers

The skills work best with the two MCP servers that come with the Uno Platform tooling. Neither is bundled in the plugin.

| Server | What the skills use it for | Without it |
|---|---|---|
| Uno documentation MCP | Searching and fetching the official Uno Platform documentation, so API details come from the docs for your version and not from the model's memory. | The agent works from the skills alone. |
| Uno App MCP | Starting the app, reading its visual tree, clicking, typing, taking screenshots and reading the Hot Reload status of an edit. | Runtime checks fall back to what the platform offers, or are reported as not run. |

[The Uno Platform MCPs](xref:Uno.Features.Uno.MCPs) describes both servers and their tools.

## Register the servers

The getting-started page of these agents registers both servers:

- [Claude Code](xref:Uno.GetStarted.AI.Claude)
- [Codex](xref:Uno.GetStarted.AI.Codex)
- [GitHub Copilot CLI](xref:Uno.GetStarted.AI.CopilotCLI)
- [Google Antigravity](xref:Uno.GetStarted.AI.GoogleAntigravity)

In VS Code, both servers are available once you [sign in to your Uno Platform account](xref:Uno.GetStarted.Licensing).

For Cursor and any other agent, register both servers with the `uno-devserver mcp install` command, described in [Registering and diagnosing Uno MCPs](xref:Uno.Features.Uno.MCPs#registering-and-diagnosing-uno-mcps). The same section shows how to check a registration with `uno-devserver mcp status`.

To register them by hand instead, add both to your agent's MCP configuration. The documentation MCP is a remote server that needs no authentication:

```text
https://mcp.platform.uno/v1
```

The App MCP is a local server, started with this command:

```bash
dotnet dnx -y uno.devserver --mcp-app
```

In claude.ai and Claude Code, the documentation MCP can also be added from the [connector catalog](https://claude.ai/connectors).

## Checking the running app without the App MCP

The [`uno-testing`](skills/uno-testing.md) skill drives a running Debug build through the App MCP. Without the App MCP, and for Release builds, it verifies the app through the platform accessibility tree instead: Windows UI Automation on Windows, and `uiautomator` on Android. On other targets it falls back to a static review of the XAML and code, and reports those checks as unverified.

If the App MCP is registered but its tools do not appear, see [AI agents common issues](xref:Uno.UI.CommonIssues.AIAgents).

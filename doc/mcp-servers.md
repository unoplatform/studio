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

Follow the page for your agent, which registers both servers:

- [Claude Code](xref:Uno.GetStarted.AI.Claude)
- [Codex](xref:Uno.GetStarted.AI.Codex)
- [GitHub Copilot CLI](xref:Uno.GetStarted.AI.CopilotCLI)
- [Cursor](xref:Uno.GetStarted.AI.Cursor)
- [Google Antigravity](xref:Uno.GetStarted.AI.GoogleAntigravity)

For any other agent, add the documentation MCP to its MCP configuration by hand. It is a remote server that needs no authentication:

```text
https://mcp.platform.uno/v1
```

In claude.ai and Claude Code, the documentation MCP can also be added from the [connector catalog](https://claude.ai/connectors).

## Checking the running app without the App MCP

The [`uno-testing`](skills/uno-testing.md) skill drives a running Debug build through the App MCP. Without the App MCP, and for Release builds, it verifies the app through the platform accessibility tree instead: Windows UI Automation on Windows, and `uiautomator` on Android. On other targets it falls back to a static review of the XAML and code, and reports those checks as unverified.

If the App MCP is registered but its tools do not appear, see [AI agents common issues](xref:Uno.UI.CommonIssues.AIAgents).

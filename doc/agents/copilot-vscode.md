---
uid: Uno.PlatformStudio.Plugin.CopilotVSCode
---

# Use the plugin in GitHub Copilot in VS Code

GitHub Copilot in VS Code installs the same plugin as GitHub Copilot CLI and gets its skills. Whether it runs the [Hot Reload hooks](../hooks.md) depends on its version and settings, and whether they have any effect there is not confirmed; the skills carry the same rule as text either way.

## Before you install

Set up [VS Code for Uno Platform](xref:Uno.GetStarted.vscode) and the [Uno MCP servers](../mcp-servers.md).

## Install

1. Add `unoplatform/studio` to the `chat.plugins.marketplaces` setting:

    ```json
    "chat.plugins.marketplaces": [
        "unoplatform/studio"
    ]
    ```

2. Install **uno-platform-studio** from the agent-plugins picker.

## Use the skills

Copilot loads a skill by itself when your request matches its description, so in agent mode you describe the task as usual. To run the app-building workflow, name its skill in your prompt:

```text
Use the uno-build-app skill to add a settings page with a dark mode switch.
```

The workflow is the one the [`uno-dev` agent](../uno-dev-agent.md) follows. If the agent picker lists **uno-dev**, you can select it instead. The [skills overview](../skills/overview.md) lists every skill.

## Uninstall

Right-click **uno-platform-studio** in the **Agent Plugins - Installed** view and select **Uninstall**, then remove the `unoplatform/studio` entry from the `chat.plugins.marketplaces` setting.

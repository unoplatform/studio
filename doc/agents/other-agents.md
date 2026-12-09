---
uid: Uno.PlatformStudio.Plugin.OtherAgents
---

# Use the skills in Cursor and other agents

Agents without plugin support, such as Cursor, Gemini CLI, Windsurf and Cline, use the same eleven skills as plain folders. The [`skills/`](https://github.com/unoplatform/studio/tree/main/skills) directory of the `unoplatform/studio` repository holds a copy of every skill for this purpose.

These agents get the skills only. There is no `uno-dev` agent and no hooks; the `uno-build-app` skill holds the same workflow, and the skills carry the Hot Reload rule as text.

## Before you install

Set up your environment as described for your agent, such as [Cursor](xref:Uno.GetStarted.AI.Cursor) or [Google Antigravity](xref:Uno.GetStarted.AI.GoogleAntigravity). Then [register the Uno MCP servers](../mcp-servers.md#register-the-servers): the Cursor page does not register them.

## Install all skills

Each skill is a self-contained folder: a `SKILL.md`, a `references/` folder it routes to, and for some skills an `assets/` folder. Copy the whole folder, never `SKILL.md` alone.

Clone the release you want. `main` can hold unreleased changes, so use the tag of the [latest release](https://github.com/unoplatform/studio/releases/latest):

```bash
git clone --branch <tag> https://github.com/unoplatform/studio.git
```

Then copy the skills into your agent's skills directory. For Cursor, at the user level:

### [**bash**](#tab/bash)

```bash
mkdir -p ~/.cursor/skills
cp -r studio/skills/uno-* ~/.cursor/skills/
```

### [**PowerShell**](#tab/powershell)

```powershell
New-Item -ItemType Directory -Force "$HOME/.cursor/skills" | Out-Null
Copy-Item studio/skills/uno-* "$HOME/.cursor/skills/" -Recurse
```

***

For other agents, use the same commands with your agent's skills directory as the target.

## Install for one project

Most agents also read skills from a folder inside the project, which you can commit and share with your team:

```text
your-project/
└── <agent-folder>/
    └── skills/
        └── uno-mvux/
            ├── SKILL.md
            └── references/
```

## Install individual skills

Copy only the folders you need:

```bash
cp -r studio/skills/uno-mvux ~/.cursor/skills/
```

The domain skills refer to each other, and `uno-build-app` names all of them, so the full set works best.

## Use the skills

Your agent loads a skill by itself when your request matches its description. To run the app-building workflow, name its skill in your prompt:

```text
Use the uno-build-app skill to add a settings page with a dark mode switch.
```

The [skills overview](../skills/overview.md) lists every skill.

## Update and uninstall

To update, pull the newer release tag and copy the folders again, replacing the old ones. To uninstall, delete the `uno-*` folders from your agent's skills directory.

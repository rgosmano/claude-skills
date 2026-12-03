---
name: connector-doctor
description: Use when the user asks whether an MCP server, connector, plugin or skill is working or connected ("is blender mcp not working", "do you see the forgegui connector", "did it install", "do you have access to X", "I signed in and it isn't working"), when an expected tool is missing from the session, or after installing or authenticating one.
---

# Connector doctor

## Overview

Run the checks first, then answer with **one confirmed cause and one fix**. A list of four possible causes means the checks weren't run. Read-only until the user approves a change.

## Where things live on the user's machine (Windows, Claude desktop app)

| Thing | Configured in | Notes |
|---|---|---|
| Claude Code MCP servers (user) | `~/.claude.json` → `mcpServers` | Add with `claude mcp add <name> -- <command>` |
| Claude Code MCP servers (one project) | `~/.claude.json` → `projects.<path>.mcpServers`, or `.mcp.json` in the repo | Only load in that folder |
| Plugins (bundle skills + MCP) | `~/.claude/settings.json` → `enabledPlugins` | Show up as `plugin:<name>:<server>` |
| claude.ai connectors (Gmail, ForgeGUI, Canva...) | claude.ai → Settings → Connectors | Shared with the web app; show as `claude.ai <Name>` |
| **Claude desktop Chat tab** servers | `%APPDATA%\Claude\claude_desktop_config.json` | **Claude Code does not read this file.** A server added only here never appears in Code sessions |
| Skills | `~/.claude/skills/<name>/SKILL.md`, plugin skills in `~/.claude/plugins/cache/` | Listed in the session's skill list |

Config changes and new tokens load only in a **new session**. The Code tab in the desktop app has no `/mcp` dialog.

**Sign-in route depends on the server type** (from its `claude mcp list` prefix):
- `claude.ai <Name>` → claude.ai → Settings → Connectors → the connector → Connect.
- `plugin:<plugin>:<server>` or a plain name → a terminal: run `claude`, type `/mcp`, pick the server, choose Authenticate, finish every browser screen through the final Allow/Authorize.

## Check order (go down until a check names a cause, then stop)

1. **In this session?** Search the tool list, then `ToolSearch` for the name (deferred tools look missing until loaded). Skills: check the skill list. Found and a cheap read call works → status `working`, done. Not found → go on.
2. **Configured for Claude Code?** `claude mcp list` (shows every server with `Connected`, `Needs authentication`, or `Failed`). Also grep `~/.claude.json`, `.mcp.json`, `settings.json` for the name. `Needs authentication` → cause found. It runs as a fresh process, so if the user already signed in and it still says this, the sign-in didn't save (usually the last Authorize screen was closed); a new session alone won't fix it. `Connected` but missing from this session → step 6.
3. **Configured only somewhere Code doesn't read?** Check `claude_desktop_config.json`. Present there but not in step 2 → cause found.
4. **Fails to start?** Run the server's command by hand (e.g. `uvx blender-mcp`, `where uvx`) and read the error.
5. **App side off?** For bridges into a local app (Blender, Roblox Studio): is the app running (`Get-Process`), is the add-on/plugin server started (e.g. Blender N-panel → BlenderMCP → Connect; `Test-NetConnection localhost -Port 9876`)?
6. **Loaded after the session started?** Config edited after session start → needs a new session.

## Answer format (one block per connector, nothing else)

```
**<Name>: <working | not in this session | needs sign-in | failing to start | app side off>**
Cause: <the one cause, with the evidence you saw, e.g. "only in claude_desktop_config.json, which Claude Code doesn't read">
Fix: <one step for the user with exact clicks/command> OR "I can run `<command>`. Want me to?"
Then: <"start a new session" if config changed, else omit>
```

## Changes need the user's OK

Never edit `~/.claude.json`, `settings.json`, `claude_desktop_config.json`, Windows security settings, or install packages without a yes. Prefer `claude mcp add/remove` over hand-editing JSON. Never print tokens or keys from config files. Sign-ins (OAuth) are the user's to click.

## Common mistakes

| Mistake | Fix |
|---|---|
| Listing every possible cause | Run the check order; report the first failing check only |
| "Restart and try again" with no cause | Name what restarting fixes (config loaded at session start) |
| Assuming a tool is missing | `ToolSearch` first; many tools are deferred |
| Telling the user to type `/mcp` in the desktop app | Pick the sign-in route by server type (see above) |
| "Restart" when `claude mcp list` still says `Needs authentication` | Re-authenticate first; restart only once it says `Connected` |
| Saying it's fixed after editing config | It's fixed once a new session shows the tools and a call works |

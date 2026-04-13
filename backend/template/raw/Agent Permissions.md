---
title: "Google Antigravity Documentation"
source: "https://antigravity.google/docs/agent-permissions"
author:
published:
created: 2026-04-10
description: "Learn how to use Google Antigravity"
tags:
  - "clippings"
---
## Agent Permissions

Antigravity uses a unified permission system to control what actions the Agent can perform on your behalf. Every action is represented as a **permission resource** that can be placed into one of three lists:

- **Allow**: The action is auto-approved without prompting.
- **Deny**: The action is blocked immediately.
- **Ask**: The Agent pauses and asks for your approval before proceeding.

## Resource String Format

Every entry in the Allow, Deny, or Ask list follows the format:

```
action(target)
```

Where `action` is one of the supported action types and `target` is a pattern describing what the permission covers.

### Supported Actions

| Action | Target Format | Matching |
| --- | --- | --- |
| `command` | `command(prefix)` or `command(*)` | Matches commands by prefix. `command(git)` matches `git add`, `git commit`, etc. |
| `read_file` | `read_file(/path)` | Matches the file or everything under the directory. Paths must be literal and absolute. Globs (`*.go`), regex, and `~` are not supported. |
| `write_file` | `write_file(/path)` | Same as `read_file`. Also implicitly covers `read_file` for the same path. |
| `read_url` | `read_url(domain)` or `read_url(*)` | Matches the domain and all subdomains. Does not match URL paths. |
| `mcp` | `mcp(server/tool)`, `mcp(server/*)`, or `mcp(*)` | Matches by exact server name. `server/*` covers all tools on that server. |

### Examples

**Allow list** — these actions run without prompting:

```
command(git)                       # Any git command
command(npm run build)             # Build commands
read_file(/home/user/project)      # Read anything in the project
write_file(/home/user/project/src) # Edit files under src/
read_url(example.com)              # Fetch any public page
mcp(workspace/*)                   # All workspace tools
```

**Deny list** — these actions are always blocked:

```
command(rm)                        # No rm commands
command(sudo)                      # No sudo
write_file(/home/user/.ssh)        # No writes to .ssh
```

**Ask list** — the Agent pauses and asks before proceeding:

```
command(*)                         # Prompt for every command
mcp(*)                             # Prompt for every MCP tool call
```
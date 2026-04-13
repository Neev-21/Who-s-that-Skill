---
type: note
tags: [configuration, structure]
created: 2026-04-11
updated: 2026-04-11
sources: "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links: "[[Rule Activation Modes]], [[Agent Workflows]]
---
# Rule and Workflow File Structure
Customizations in Antigravity are defined in specific file locations within the workspace or local machine.

### Rules (`.md` format)
- **Workspace Rules:** `.agent/rules/`
- **Global Rules:** `~/.gemini/GEMINI.md`

### Workflows (`.md` format)
- **Workspace Workflows:** `.agent/workflows/`
- **Global Workflows:** `~/.gemini/antigravity/global_workflows/`

### MCP Configuration
- **Raw Config:** `mcp_config.json` (accessible via "View raw config" in MCP Store).

Managing these files directly allows for version-controlled, project-specific agent behavior and external tool integration.

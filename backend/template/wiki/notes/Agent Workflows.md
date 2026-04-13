---
type: note
tags:
  - agent
  - workflows
created: 2026-04-11
updated: 2026-04-11
sources:
  - "[[Source - Rules and Workflows]]"
  - "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links:
  - "[[Automated Workflow Generation]]"
  - "[[Rule and Workflow File Structure]]"
---
# Agent Workflows
Workflows are active procedures or "Playbooks" triggered manually via `/` commands (e.g., `/review`). They are designed for complex, multi-step tasks that the agent executes sequentially.

### Key Characteristics:
- **Trigger:** Manual invocation (e.g., `/test`).
- **Structure:** Sequential list of steps; can chain other workflows.
- **File Format:** Markdown (`.md`) files.

### Locations:
- **Workspace:** `.agent/workflows/`
- **Global:** `~/.gemini/antigravity/global_workflows/`

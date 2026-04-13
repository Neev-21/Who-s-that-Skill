---
type: note
tags:
  - mcp
  - connectivity
created: 2026-04-11
updated: 2026-04-11
sources:
  - "[[Source - MCP Integration]]"
  - "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links:
  - "[[MCP Context Resources]]"
  - "[[MCP Custom Tools]]"
  - "[[MCP Authentication Methods]]"
---
# Model Context Protocol Overview
If Antigravity agents are the "brains," **MCP servers** are the **"nerves"** connecting them to external tools, databases, and APIs. MCP (Model Context Protocol) is the "USB-C of AI apps," providing a standard for tools and resources.

### Management:
- **MCP Store:** Built-in UI for one-click discovery and installation (e.g., Firebase, GitHub).
- **Custom Configuration:** For internal or niche servers, users edit `mcp_config.json` directly (accessible via "View raw config").
- **Universal Discovery:** Once configured, the agent discovers and calls tools (e.g., `firebase.deploy`, `github.list_issues`) automatically as part of its plan.

MCP turns Antigravity from a code editor into a **full dev-stack orchestrator**.

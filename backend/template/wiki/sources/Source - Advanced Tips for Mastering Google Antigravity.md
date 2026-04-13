---
type: source
created: 2026-04-11
updated: 2026-04-11
sources: "[[raw/Advanced Tips for Mastering Google Antigravity]]"
---
# Source - Advanced Tips for Mastering Google Antigravity
## Summary
A deep-dive into the "Agent-First" workflow of Google Antigravity. It covers advanced orchestration techniques, the technical distinction between Rules (passive constraints) and Workflows (active procedures), and the integration of MCP servers for tool extension. It also provides strategies for model selection (Gemini vs. Claude vs. GPT-OSS) and describes the capabilities of the Integrated Browser Agent for automated UI testing and visual verification.

## Key Takeaways
- **Parallel Orchestration:** Treat Agent Manager as a parallel processing engine; spawn specialized agents for concurrent tasks (e.g., refactoring vs. testing).
- **Rule Activation Modes:** Rules can be set to Always On, Glob Pattern, Model Decision, or Manual.
- **Rule/Workflow Locations:** Workspace rules in `.agent/rules/`, Global rules in `~/.gemini/GEMINI.md`. Workflows in `.agent/workflows/` or `~/.gemini/antigravity/global_workflows/`.
- **MCP Infrastructure:** MCP servers act as "nerves" connecting agents to external tools via the MCP Store or `mcp_config.json`.
- **Model Specialization:** Gemini 3 Pro is optimized for design and internal IDE features; Claude 4.5 excels at natural language and code review; GPT-OSS is used for basic tasks to save tokens.
- **Browser Agent:** Can record video, take screenshots, and execute end-to-end UI tests based on natural language prompts.
- **Artifact-First Review:** Vetoing and editing logic at the Implementation Plan or Task List stage is more efficient than correcting generated code.

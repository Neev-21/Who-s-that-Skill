---
type: note
tags: [rules, automation]
created: 2026-04-11
updated: 2026-04-11
sources: "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links: "[[Agent Skills Standard]], [[Strict Mode Security]], [[Rule and Workflow File Structure]]
---
# Rule Activation Modes
Rules are passive constraints that guide the agent's thinking (System Prompt level). They can be configured with specific activation triggers:

- **Always On:** Injected into every prompt. (Best for: "No PII logging" or "Use TypeScript Strict Mode").
- **Glob Pattern:** Activates only for specific file types (e.g., `**/*.test.ts`).
- **Model Decision:** Agent decides if the rule is relevant to the current task.
- **Manual:** You must explicitly reference it (e.g., `@security-rule`) to activate it.

This granularity allows for precise enforcement of coding standards without polluting the context window for unrelated tasks.

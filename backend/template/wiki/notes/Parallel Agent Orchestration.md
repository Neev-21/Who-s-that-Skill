---
type: note
tags: [orchestration, efficiency]
created: 2026-04-11
updated: 2026-04-11
sources: "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links: "[[Agent Manager Birds-Eye View]], [[Multi-Step Task Execution]]
---
# Parallel Agent Orchestration
The Agent Manager serves as a **parallel processing engine** rather than a simple history tab. Advanced users treat agents like **specialized contractors** (asynchronous threads) instead of single-threaded chatbots.

### Strategic Threading Example:
- **Thread 1 (Refactor):** "Refactor `auth.ts` to use the new provider pattern. Do not change behavior."
- **Thread 2 (Testing):** "Write comprehensive unit tests for `auth.ts` covering edge cases for backward compatibility."

By spawning multiple specialized agents, developers can effectively "clone" themselves, exponentially increasing development speed.

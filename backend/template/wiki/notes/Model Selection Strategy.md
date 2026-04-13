---
type: note
tags: [models, strategy]
created: 2026-04-11
updated: 2026-04-11
sources: "[[Source - Advanced Tips for Mastering Google Antigravity]]"
links: "[[Model Rate Limits and Quotas]]"
---
# Model Selection Strategy
Antigravity allows users to switch between different high-performance models for each agent session. Selecting the right model for the task optimizes results and token usage.

### Model Tiers:
- **Gemini 3 Pro:** The flagship model for Antigravity.
	- **Optimized For:** Design, complex code generation, and interacting with internal Antigravity features/APIs.
- **Claude 4.5 (Sonnet/Opus):**
	- **Optimized For:** Natural language copy, documentation, and high-fidelity code review.
	- **Modes:** Standard vs. Thinking (reasoning-intensive).
- **GPT-OSS:**
	- **Optimized For:** Simple/trivial tasks where token economy is a priority.

### Best Practices:
- **Task Switching:** If one model fails, switch models mid-task to get a fresh perspective.
- **Preview Limitations:** Be mindful of the fixed quotas during the public preview phase; plan long sessions around replenishment.

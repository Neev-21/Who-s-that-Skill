---
type: note
tags:
  - security
  - terminal
created: 2026-04-11
updated: 2026-04-11
sources:
  - "[[Source - Sandbox Mode]]"
links:
  - "[[Platform-Specific Sandboxing]]"
  - "[[Strict Mode Security]]"
---
# Terminal Sandboxing Mechanism
Sandboxing provides kernel-level isolation for terminal commands. When enabled, commands run in a restricted environment with limited file system and network access. This prevents the agent from accidentally modifying or deleting sensitive files outside the designated workspace.

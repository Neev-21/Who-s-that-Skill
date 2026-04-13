---
type: note
tags:
  - security
  - infrastructure
created: 2026-04-11
updated: 2026-04-11
sources:
  - "[[Source - Sandbox Mode]]"
links:
  - "[[Terminal Sandboxing Mechanism]]"
---
# Platform-Specific Sandboxing
Antigravity implements sandboxing differently based on the host OS:
- **macOS**: Utilizes Seatbelt (`sandbox-exec`), Apple's kernel-level mechanism.
- **Linux**: Utilizes `nsjail` for process isolation.
Both platforms focus on restricting file system writes and network connectivity.

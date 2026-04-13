---
type: note
tags:
  - security
  - browser
created: 2026-04-11
updated: 2026-04-11
sources:
  - "[[Source - Allowlist Denylist]]"
  - "[[Source - Strict Mode]]"
links:
  - "[[Strict Mode Security]]"
  - "[[Browser Subagent Capabilities]]"
---
# Browser Security Policies
Antigravity uses a two-layer security system for browser access: a server-side **Denylist** (Google Superroots) and a local **Allowlist**. In [[Strict Mode Security]], these policies are strictly enforced, and the agent is blocked from navigating to any URL not explicitly trusted.

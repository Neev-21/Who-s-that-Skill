# Google Antigravity: The Master Walkthrough Guide (Zero to Hero)

---
# 📜 System Documentation
**Guide Type:** Detailed Walkthrough / Comprehensive Synthesis
**Methodology:** [[Digital Zettelkasten]] / Slip-box Extraction
**Tags:** #antigravity #walkthrough #ai-orchestration #guide #vibe-coding #best-practices
**Generated:** 2026-04-11
**Objective:** To provide an exhaustive, sequential manual for Google Antigravity, guiding users from installation to professional-grade automation.

---

## Phase 1: Onboarding and Environment Setup
Before you write your first line of code, you must establish a robust foundation. #onboarding

### 1.1 Installation and Login
1.  **Download**: Visit `anti-gravity.google` and download the installer for your OS (Mac/Win/Linux).
2.  **Authentication**: Log in with your personal Google account. Note: Age verification (18+) is required [[Source - FAQ]].
3.  **Default Browser**: Ensure Google Chrome is installed, as Antigravity uses a [[Separate Chrome Profile Isolation]] for automated testing.

### 1.2 Initializing Your First Workspace
Antigravity operates on a "Folder-as-Project" model.
1.  **Open Folder**: Select a dedicated directory for your project.
2.  **The Constitution**: Create an `agents.md` or `gemini.md` file in the root. These files define your project-level instructions and [[Three-Layer Agent Architecture]].
3.  **Command**: Type `instantiate @agents.md` in the agent panel to have the system build your directory structure (temp, scripts, environment) automatically [[Source - Antigravity Tips and trics]].

💡 **Tip:** Use the **"Template Strategy"**. Keep a golden copy of your `gemini.md` and standard [[Agent Skills Standard]] in a desktop folder. Duplicate this for every new project to reduce setup time to zero.

---

## Phase 2: Mastering the Editor (Basic Tasks)
The [[Editor]] is your primary surface for "Vibe Coding"—where natural language meets implementation. #interface

### 2.1 AI-Driven Navigation
- **Supercomplete**: As you type, the agent suggests large blocks of code. Press `Tab` to accept.
- **Tab-to-Jump**: Look for the "Tab to jump" icon to move your cursor to the next logical edit point instantly [[Source - Tab and Navigation]].
- **Tab-to-Import**: Simply type a class name; if the import is missing, `Tab` will add the `import` statement to the top of your file.

### 2.2 The Command Interface (`Cmd+I` / `Ctrl+I`)
This is the heart of inline generation. 
- **Action**: Highlight a block of code and press `Cmd+I`.
- **Prompt**: "Refactor this to use a custom hook" or "Add error handling."
- **Terminal**: Use the same shortcut in the integrated terminal to generate complex shell commands like "Find all processes on port 3000 and kill them" [[Source - Command]].

✅ **Best Practice:** **Restrict Highlighting**. Don't ask the agent to refactor 500 lines at once. Highlight atomic blocks to keep the [[Antigravity Reasoning System]] focused.

---

## Phase 3: Orchestration and the FLOW Framework
Transition from simple coding to app orchestration using the [[FLOW Framework for App Development]]. #workflow

### 3.1 Step F: Frame
- **Task**: Before coding, open a conversation in the [[Agent Manager Birds-Eye View]].
- **Action**: State your idea. **Pro Tip:** Use an external LLM (like Claude) first to challenge your thinking and refine the problem into an SOP or prompt before moving into Antigravity.
- **Logic**: 55 minutes on the problem, 5 minutes on the solution.

### 3.2 Step L: Layout
- **Task**: Predefine the visual "Vibe" and project logic.
- **Action**: Upload your logos and `brand-guidelines.md`. Define project-specific constraints in `gemini.md`.
- **Tool**: Use [[Nano Banana Image Integration]] by prompting: "Generate UI assets based on these guidelines" [[Source - 15 Essential Google Antigravity Tips and Tricks]].

### 3.3 Step O: Orchestration (The Multi-Agent Play)
This is where you act as a manager, not a typist.
1.  **Spawn Agents**: Open the Agent Manager and click `+` on your workspace to create **Specialized Contractors**.
2.  **Strategic Threading**: 
    - **Thread 1 (Core):** "Refactor `auth.ts` to use the new provider pattern."
    - **Thread 2 (QA):** "Write Jest tests for the current version of `auth.ts` for backward compatibility."
3.  **Parallelism**: Both agents work in the background. Use the [[Agent Manager Inbox]] as a **Universal Dashboard** to approve their [[Implementation Plan Artifact]] steps.

### 3.4 Step W: World
- **Action**: Connect your workspace to GitHub via MCP.
- **Result**: Every approved change reflects in your repo. Link to Vercel for instantaneous "push-to-deploy" workflows.

---

## Phase 4: Advanced Auditing and "Self-Healing"
Professional usage requires rigorous verification. #advanced

### 4.1 Strategic Vetoing
When an agent produces an [[Implementation Plan Artifact]], do not just click "Proceed."
- **Direct Plan Editing**: You can edit the plan artifact itself to correct logic *before* code generation.
- **Strategic Vetoing**: If the agent proposes a library or pattern you dislike, veto it. This forces the agent to learn your preferences faster [[Source - Advanced Tips for Mastering Google Antigravity]].
- **Collaborative Annotation**: Use [[Collaborative Annotation on Artifacts]] to comment on specific lines (e.g., "Use Fetch instead of Axios").

### 4.2 Browser Automation and Visual QA
Use the [[Browser Subagent Capabilities]] for end-to-end testing.
- **Visual Verification**: The agent can record video or take screenshots (e.g., `verification_proof.png`) of its test runs.
- **Audit**: Use the [[Browser Visual Inspection Feature]] to see where the agent clicked and check console logs for self-healing logic.
- **Prompt**: "Navigate to the cart, click checkout, and verify the modal appears. Save a screenshot."

### 4.3 Self-Annealing (Self-Healing)
If a terminal command fails or a build breaks:
- **Action**: Don't fix it manually. Point the agent to the log.
- **Prompt**: "The build failed with error X. Use [[Self-Healing System Logic]] to fix it."
- **Logic**: The agent analyzes the error and proposes a fix autonomously.

---

## Phase 5: Customization and Governance
Make the IDE your own through Rules, Skills, and MCP. #customization

### 5.1 Rules vs. Workflows
- **Rules**: Passive constraints guiding the agent's thinking (System Prompt level).
    - **Activation Modes**: Always On, Glob Pattern (e.g., `**/*.test.ts`), Model Decision, or Manual (`@mention`).
    - **Locations**: Global (`~/.gemini/GEMINI.md`) or Workspace (`.agent/rules/`).
- **Workflows**: Active "Playbooks" or sequential scripts triggered by `/`.
    - **Locations**: Global (`~/.gemini/antigravity/global_workflows/`) or Workspace (`.agent/workflows/`).

### 5.2 MCP (The Nervous System)
Connect to your entire stack via the [[Model Context Protocol Overview]].
- **MCP Store**: Built-in UI for one-click discovery of servers (Firebase, GitHub, etc.).
- **Config Path**: `mcp_config.json` (Raw config for custom servers like Context-7).
- **Tip**: Treat MCP servers as the "nerves" out into your infrastructure. Keep tool counts under 50 for better reasoning speed.

### 5.3 Model Selection Strategy
Choose the right brain for the task via the [[Model Selection Strategy]]:
- **Gemini 3 Pro**: Best for design, complex code generation, and internal IDE features.
- **Claude 4.5**: Best for natural language copy, documentation, and high-fidelity code review.
- **GPT-OSS**: Best for trivial tasks or when token economy is prioritized.

---

## Phase 6: Security and Safety
Antigravity provides kernel-level protection for your host machine. #security

### 6.1 Strict Mode and Sandboxing
- **Strict Mode**: ON by default for untrusted repos. Forces "Request Review" for all actions [[Source - Strict Mode]].
- **Terminal Sandboxing**: Uses Seatbelt (macOS) or nsjail (Linux) to block the agent from accessing your `~/.ssh` folder [[Source - Sandbox Mode]].
- **Permission Format**: Use `action(target)` strings (e.g., `write_file(/src)`) to define safe zones.

⚠️ **Warning:** Be aware of [[Markdown Image Exfiltration Risk]]. Never store raw API keys in plain text in your documentation files.

---

## 7. Master Checklist for Professional Orchestration
1.  ✅ **Atomize**: Never give a huge task. Use [[Subtask Modularization]].
2.  ✅ **Parallelize**: Use [[Parallel Agent Orchestration]] to run concurrent threads (Refactor vs. QA).
3.  ✅ **Interrogate**: Always edit or veto the Implementation Plan before clicking "Proceed."
4.  ✅ **Persist**: Use [[Knowledge Items Persistent Memory]] to ensure the agent remembers your style across sessions.

---
*Created by Gemini CLI - Digital Zettelkasten Knowledge Synthesis.*
*References: [[index]], [[MOC - Agent Intelligence]], [[MOC - Security and Governance]], [[ingest-tracker]], [[Rule and Workflow File Structure]].*

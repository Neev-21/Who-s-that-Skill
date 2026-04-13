# Gemini CLI Wrapper Desktop App - Implementation Plan

## 1. Understanding Summary
- **Goal:** Build a downloadable desktop chatbot application using a modern, futuristic web UI that acts as a graphical wrapper over an existing Gemini CLI tool.
- **Target Audience:** Public users seeking an easy-to-install, modern OS-native application interface without needing to directly interface with complex terminal flows.
- **Key Constraints:** 
  - The frontend must be built strictly with standard web technologies (HTML/CSS/JS) to achieve lightweight futuristic aesthetics.
  - The backend controller bridging logic must be constructed purely in Python.
  - Requires the use of `PyWebView` to orchestrate bidirectional UI and OS integrations.
  - Must automatically scaffold user-selected working directories dynamically.
  - Must support conversational continuity allowing the user to "counter-question".

## 2. Technical Decision Log
- **Architecture Strategy:** `PyWebView` running an HTML frontend mapping API callbacks to a Python backend controller class.
- **Packaging Strategy:** End-application distributed out-of-the-box as a native standalone executable compiled via `PyInstaller`.
- **Workspace Handling (Templating):** Hardcoding specific file-creation commands is rigid. Instead, the application bundles a flexible `template/` folder containing core requirements (e.g., `Gemini.md` and related metadata folders). When users select an empty target workspace, the Python backend executes a strict recursive directory clone copying the template over natively.
- **CLI Interaction (Interactive Subprocess REPL):** Instead of executing the CLI via atomic shell calls (thus losing conversational history), the backend will attach via `subprocess.Popen` configuring `stdin` and `stdout` PIPEs on a long-running instance. New questions pipe to `stdin`, maintaining bot memory seamlessly over prolonged sessions.

---

## 3. Phased Implementation Roadmap

### Phase 1: Environment and Core Backend Bridge
- Establish the main Python controller architecture leveraging `PyWebView`.
- Expose Python backend API classes securely to the Javascript frontend.
- Build the **Workspace Manager Module**:
  - Call OS-native UI submenus prompting user folder selection.
  - Write robust scaffolding logic mapping the internal `template` structure via `shutil.copytree` to the target working environment safely.

### Phase 2: CLI Integration and Stream Architecture
- Build the **CLI Subprocess Controller**:
  - Spawn the external Gemini CLI application directly bound to the user's active workspace variables securely in the background.
  - Attach Python daemon threads capturing streaming standard out (`stdout`) continuously.
  - Serialize stream characters encoding lines asynchronously crossing the Python-to-Javascript bridge guaranteeing smooth typewriter aesthetics without blocking UI main loops.

### Phase 3: Futuristic UI Implementation
- Design the overarching HTML/CSS/JS layouts ensuring lightweight dependencies prioritizing native performance speeds.
- Employ dark mode foundations, glassmorphism logic, glowing accents, and smooth interactive view transitions fulfilling the visual request.
- Construct the local **Setup Modal** instructing non-technical users natively bridging into the Workspace manager selection menus.
- Implement the **Interactive Chat View**:
  - Render message DOM updates isolating user inquiries vs structured AI inputs natively.
  - Construct Javascript character stream-syncing logic rendering `subprocess` returns dynamically natively.

### Phase 4: Packaging and Stability Polish
- Finalize Python `try/except` guardrails encompassing missing executables or failed UI renderings gracefully reporting back to the user without silent crashes.
- Draft overarching installation guidelines.
- Execute unified `.spec` routines translating Python source mappings, internal HTML UIs, and backend libraries securely across `PyInstaller` mapping flags bridging to a single compiled application.

# LLM Wiki Schema: Zettelkasten Edition (GEMINI.md)
This schema defines the structure and workflows for a descriptive, atomic Digital Zettelkasten (Slip-box).

## 1. Directory Structure
- `/raw/`: **Reference Store.** Immutable original sources.
- `/wiki/sources/`: **Literature Notes.** Summaries of specific raw files with metadata.
- `/wiki/notes/`: **Permanent Notes (The Slip-box).** Atomic, self-contained ideas with descriptive titles.
- `/wiki/entities/`: **Entity Notes.** Specialized notes for people, organizations, or specific tools.
- `/wiki/maps/`: **Maps of Content (MOC).** Thematic indexes that organize atomic notes into higher-level narratives.
- `/wiki/index.md`: **Entry Point.** A high-level catalog of the entire Slip-box.
- `/wiki/log.md`: **Process Log.** Chronological record of system growth.

## 2. Page Conventions (The Atomic Rule)
Every note in `/wiki/notes/` must follow these principles:
1.  **Atomicity:** One note = One idea. If a note covers two distinct concepts, it must be split.
2.  **Autonomy:** A note must be understandable on its own, even if it links to others.
3.  **Descriptive Naming:** Use clear, declarative titles (e.g., `Context-Aware Terminal Sandboxing`).
4.  **YAML Frontmatter:**
    ```yaml
    ---
    type: [source|note|entity|moc|index|log]
    tags: []
    created: YYYY-MM-DD
    updated: YYYY-MM-DD
    sources: [[Source - Name]]
    links: [[Related Note Name]]
    ---
    ```

## 3. Workflow: The Ingest (Atomic Extraction)
1.  **Create Literature Note:** Summarize the source in `/wiki/sources/`.
2.  **Extract Atomic Ideas:** Break the source into its smallest constituent "claims" or "features."
3.  **Create/Update Permanent Notes:** 
    - For each idea, create a new file in `/wiki/notes/`.
    - If the idea already exists, append new info and cite the source.
4.  **Connect the Web:** Every new note **must** link to at least one existing note.
5.  **Update MOCs:** Add the note to relevant Maps of Content in `/wiki/maps/`.

## 4. Workflow: Knowledge Audit
Periodically, or before a major ingest:
1.  **Scan Sources:** List all files in `/raw/`.
2.  **Compare Tracker:** Cross-reference against `wiki/ingest-tracker.md`.
3.  **Check Sync:** Verify if the file content hash matches the recorded hash.
4.  **Identify Actions:** 
    - Mark as **NEW** if missing from tracker.
    - Mark as **STALE** if hash differs.
    - Mark as **INGESTED** if fully processed.

## 5. Workflow: Create an Evernote (Knowledge Synthesis)
When requested to generate a comprehensive guide or "Evernote":
1.  **Survey MOCs:** Read all Maps of Content in `/wiki/maps/` to understand the thematic structure.
2.  **Gather Atomic Notes:** Pull content from `/wiki/notes/` based on the MOC hierarchies.
3.  **Synthesize:** Organize the atomic information into a logical flow (e.g., Fundamentals -> Operations -> Advanced -> Security).
4.  **Enrich:** Include tips, tricks, and best practices extracted from literature notes in `/wiki/sources/`.
5.  **Output:** Save as a single, high-fidelity Markdown document in the designated directory.

## 6. Workflow: The Refactor (Slip-box Maintenance)
1.  **Split:** Break large notes into smaller atomic units.
2.  **Synthesize:** Create new MOCs for clusters of notes that lack higher-level organization.
3.  **Lint:** Audit for orphan notes, ghost links, and broken cross-references.

---
type: note
tags: [skills, metadata, structure]
created: 2026-04-12
updated: 2026-04-12
sources: ["[[Source - Skill Catalog]]"]
links: ["[[Agent Skills Standard]]", "[[Skill Discovery and Activation]]"]
---

# Skill Catalog Structure

The Skill Catalog documents agent capabilities using a standardized metadata schema. Each skill is defined by four core attributes that facilitate automated discovery and retrieval:

- **Skill (Identifier)**: A unique, human-readable slug (e.g., `architecture-decision-records`) that identifies the skill.
- **Description**: A high-level explanation of the skill's purpose and its intended use case. This is used by the agent during the discovery phase.
- **Tags**: Semantic labels that allow for thematic grouping across different categories.
- **Triggers**: A specialized list of keywords, phrases, or specific context markers that indicate the skill's relevance. These allow for more granular activation than general descriptions.

The use of "Triggers" suggests a deterministic layer on top of the agent's semantic understanding, ensuring high-confidence activation for known patterns.

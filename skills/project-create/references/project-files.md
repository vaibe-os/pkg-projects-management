# Project file outlines

Use the language of the project brief for prose. Use only confirmed facts and omit optional headings that would be empty.

## vaibe.yaml

```yaml
schema:
  kind: Project
  version: 1.0
name: База клиентов
created: "YYYY-MM-DD"
status: "active"
parent: null
members:
  - vaibe-os
```

Use the creation date and current project status. Set `parent` to the parent project's directory name when known.

## README.md

1. Project display name.
2. `## Описание` for a one-sentence description.
3. `## О проекте` for the goal, intended outcome, and relevant context.
4. `## Ресурсы` for confirmed links to repositories, documents, or tools.

Immediately after the title, show a linked participants section only for two or more people in this project. Exclude service accounts and the built-in agent.

Add a short knowledge index when the project has durable references. Link to task and plan files for current work.

## AGENTS.md

1. `# <Project name> — agent instructions`.
2. `## Read before working` with relative links to `README.md`, `vaibe.yaml`, the relevant task, and only the knowledge files needed for the work.
3. `## Working conventions` covering the project directories and any confirmed scope or project-specific rules.
4. A participants section with the complete ordered membership including the agent, with usernames and relative links.
5. `## Verification` when the project has known checks. Record actual project commands and conditions for acceptance.

Keep the file short. Store product facts in the README or knowledge base and work history in the corresponding task card.

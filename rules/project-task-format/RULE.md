# Project task format

Store task cards in `projects/{project-slug}/tasks/{NUM}-{task-slug}/task.md`. Use an English kebab-case slug for the task directory. Use at least three digits, retaining leading zeros. Allocate the next number after the highest ID across live and archived cards. Reserve `000` for `tasks/000-archive/`. Archived tasks keep their original ID and results and remain visible to dependency checks.

New cards use this form:

```markdown
---
schema: v2
id: "001"
project: "Название проекта"
status: "открыта"
priority: "Средний"
assignee: "vAIbe-OS"
reviewer: null
created: "YYYY-MM-DD"
completed: null
result_version: null
depends_on: []
related_to: []
tags: []
---

# Задача: Название

## Описание задачи

## Требования

## Контекст
```

For v2, read and write structured state in frontmatter. Add `## Статус` only when there is a human-readable event, blocker, review note, or closure reason to record. For legacy v1 cards without `schema`, keep the existing shape. Read the status bullets when frontmatter is missing and reconcile mirrored fields on edits. Flag disagreements when reporting. Keep project-specific schemas such as `v2.hadi` and follow the vocabulary declared in the project's `AGENTS.md`.

Default statuses are `открыта`, `в процессе`, `на холде`, `выполнена`, `отказ`, and `архивировано`. Use `выполнена` for verified delivery, `отказ` for a closed task without delivery, and `на холде` for a pause. Archival changes both the folder and the status. Default priorities are `Критический`, `Высокий`, `Средний`, and `Низкий`.

Use `depends_on` for prerequisites and `related_to` for associations. Use quoted IDs such as `"010"` within the project and `"another-project/010"` across projects. A required upstream artifact remains a dependency after delivery. Use one assignee and an optional reviewer. Prefer role-qualified entries from `team/` when a roster exists.

Save file deliverables under the next numeric `results/v{N}/`. Keep previous versions and legacy files directly under `results/`. Keep the card at the task root. On delivery set `completed` and `result_version` to the delivered `v{N}` or `inline` for changes outside `results/`. Link the evidence under `## Результаты выполнения`.

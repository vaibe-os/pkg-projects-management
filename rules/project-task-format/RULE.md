# Project task format

Store each task in `projects/{project-name}/tasks/{NUM}-{task-name}/`. Preserve the title supplied for the task as the folder name after its numeric prefix, including Russian, case, and spaces. Use a separately supplied folder name when the user gives one. When choosing the folder name yourself, default to lowercase English kebab-case. Agree on a valid alternative if the name contains characters that cannot be used in a filesystem path. Use at least three digits, retaining leading zeros. Allocate the next number after the highest ID across live and archived tasks. Reserve `000` for `tasks/000-archive/`. Archived tasks keep their ID and results and remain visible to dependency checks.

Every task has three files at its root:

- `README.md` describes the outcome, requirements, context, change specification when applicable, and verified results. Use `## Статус` for a prose log when there is a blocker, review note, or closure reason.
- `AGENTS.md` tells agents what to read and how to work on this task. Link to the task README, task manifest, and project instructions. Add task-specific constraints or checks that are known.
- `vaibe.yaml` holds all structured state and identifiers. Use the actual project directory name in `project`.

```yaml
schema:
  kind: Task
  version: 1.0
name: Проверить импорт
id: "001"
project: "База клиентов"
status: "open"
priority: "medium"
assignee: "vaibe-os"
reviewer: null
created: "YYYY-MM-DD"
completed: null
result_version: null
depends_on: []
related_to: []
tags: []
```

For tasks created from an inter-instance proposal, add optional `source_message` metadata with `sender` and `message_id` from the incoming message. Keep this identity when moving the task into the archive.

Read status, priority, ownership, dates, result version, and dependencies from `vaibe.yaml`. Keep metadata out of the Markdown body. Read status and priority codes and display labels with `vaibe schema show Task`. Preserve integration-owned fields. Store the schema defaults for new tasks unless explicitly specified. A completed task requires verified delivery and evidence. Archive by moving the directory, preserving status and priority. Do not rewrite stored values during read-only work.

Use `depends_on` for prerequisites and `related_to` for associations. Use quoted IDs such as `"010"` within the project. Across projects, use the actual project folder name followed by the task ID, such as `"another-project/010"` or `"База клиентов/010"`. A required upstream artifact remains a dependency after delivery. Use one assignee and an optional reviewer. Resolve both usernames against the owning project's `members` list and their instance-level member cards.

Use `vaibe-os` when the agent owns the work, `не назначен` for unassigned work, and `null` when no reviewer is assigned. Internal and external members can fill either task role. Use `project-membership` when the user confirms that a new assignee or reviewer should join the project.

Save file deliverables under the next numeric `results/v{N}/` and keep previous versions. On delivery set `completed` and `result_version` in the manifest. Use the delivered `v{N}` or `inline` for changes outside `results/`. Link the evidence under `## Результаты выполнения` in the README.

Use `vaibe schema show Task` for fields and stored codes. Show localized titles in reports. Check saved manifests with `vaibe schema validate`.

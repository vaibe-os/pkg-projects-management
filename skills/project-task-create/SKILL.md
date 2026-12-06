---
name: project-task-create
description: Create a numbered task with a manifest, a README for its requirements, and AGENTS.md for execution instructions.
---

# project-task-create

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>). Resolve the project and read its manifest, README, local instructions, related tasks, and relevant knowledge. Identify the requested outcome, acceptance criteria, project boundaries, prerequisites, and supplied source links. Ask only for missing decisions that materially affect the task. Use usernames from the project's `members` list for the assignee and reviewer. When the user confirms a new member, use `project-membership` before assigning them.

Check live and archived task manifests for duplicates and allocate the next number. Preserve an explicitly supplied task name in the numbered folder, for example `tasks/014-Проверить импорт/`. Use English kebab-case when choosing the directory name yourself.

1. Write `vaibe.yaml` using the Task schema in the task format rule. List dependencies separately from related tasks. Use the project's status vocabulary if defined.
2. Write `README.md` with `Описание задачи`, `Требования`, and `Контекст`. Link source material at its existing path and retain important user-provided references.
3. Write `AGENTS.md` with relative links to the task README, task manifest, and project instructions. Include any task-specific execution constraints or checks.

For a spec-driven project, add `## Спецификация изменения` to the task README with the affected specification files, precise change in behavior, acceptance criteria, and decisions the work needs. Keep this proposal in the README until the change is delivered.

Verify that all three files exist and the Task manifest parses. Return the project, ID, task README path, and key prerequisites. Leave execution to `project-task-execute` when requested.

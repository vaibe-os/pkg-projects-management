---
name: project-task-create
description: Create a numbered task with a manifest, a README for its requirements, and AGENTS.md for execution instructions.
---

# project-task-create

Batch independent reads of the applicable rules, schema and project files.
Reuse the current project inventory. Recheck mutable IDs immediately before
writing. Create the authorized files together and validate them in one pass.
Do not enumerate unrelated projects or repeat a completed check.

Read [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>). Resolve the project and read its manifest, README, local instructions, related tasks, and relevant knowledge. Identify the requested outcome, acceptance criteria, project boundaries, prerequisites, and supplied source links. Ask only for missing decisions that materially affect the task. Use usernames from the project's `members` list for the assignee and reviewer.

Before writing, show a brief naming the recipient, observable result, constraints, significant sources, and how the reviewer will judge it. Let the person check consequential assumptions. For example, ranking sources by popularity may miss a required primary source. Offer real alternatives and wait when that choice matters. Reuse an approved brief. For a received proposal, check the exact sender and message ID across active and archived tasks and shared work in progress immediately before writing. Resume the match or stop on competing copies.

For discussion or review, show the proposed brief and missing inputs in chat and stop before creating files or changing membership. A direct request to create a card authorizes that operation within project constraints. It does not start the task.

Check live and archived task manifests for duplicates and allocate the next number. Preserve an explicitly supplied task name in the numbered folder, for example `tasks/014-Проверить импорт/`. Use English kebab-case when choosing the directory name yourself.

1. Use `project-membership` for a confirmed addition before assigning a new member. Write `vaibe.yaml` using the Task schema in the task format rule. List dependencies separately from related tasks. Read allowed values and defaults with `vaibe schema show Task`.
2. Write `README.md` with `Описание задачи`, `Требования`, and `Контекст`. Link source material at its existing path and retain important user-provided references.
3. Write `AGENTS.md` with relative links to the task README, task manifest, and project instructions. Include any task-specific execution constraints or checks.

For a spec-driven project, add `## Спецификация изменения` to the task README with the affected specification files, precise change in behavior, acceptance criteria, and decisions the work needs. Keep this proposal in the README until the change is delivered.

Verify that all three files exist and the Task manifest parses. Return the project, ID, task README path, and key prerequisites. If asked to create and start together, pass the one saved card and existing authorization to `project-task-execute`. Otherwise stop after creation.

---
name: project-task-create
description: Create a numbered v2 task card with a clear outcome, requirements, context, dependencies, and ownership.
---

# project-task-create

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>). Resolve the project and read its README, local instructions, related cards, and relevant knowledge. Identify the requested outcome, acceptance criteria, project boundaries, prerequisites, and supplied source links. Ask only for missing decisions that materially affect the card. Use the team roster when available to identify the assignee and reviewer.

Check live and archived cards for duplicates and allocate the next unused number. Preserve an explicitly supplied task name in the numbered folder, for example `tasks/014-Проверить импорт/`. Use English kebab-case when choosing the directory name yourself. Create the new card and use `schema: v2` for the default vocabulary. When the project declares a custom schema, use its declared variant. Include `Описание задачи`, `Требования`, and `Контекст`. List dependencies separately from related cards. Link source material at its existing path and retain important user-provided references.

For a spec-driven project, add `## Спецификация изменения` with the affected specification files, precise change in behavior, acceptance criteria, and decisions the work needs. Keep this proposal in the card until the change is delivered.

Return the project, ID, card path, and key prerequisites. Leave execution to `project-task-execute` when requested.

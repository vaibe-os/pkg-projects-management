---
name: project-plan-create
description: Create a numbered sprint, full, or checkpoint plan from the project's goals, task cards, and decisions.
---

# project-plan-create

Read [plan format](<.vaibe/packages/project-manager/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>).
Use [plan outlines](references/plan-outlines.md) to choose the sections for the selected plan type.

1. Identify the project and planning horizon. Read its manifest, README, local instructions, relevant knowledge, recent summaries under `meetings/`, latest plan, and task inventory. Read task state and dependencies from task manifests. Check for duplicate IDs, stale estimates, and unresolved dependencies before committing to an order. For a spec-driven project, compare its current specification with the target design or milestone.
2. Choose the plan type, define its focus, order dependencies, and group executable tasks into baskets. Keep live blockers and decisions close to the top. Link tasks and attribute decisions to their sources. Identify any missing task cards.
3. Write the next numbered plan in `plans/`. Preserve older plans. Report the new link, top priorities, and decisions that require the user.

---
name: project-plan-create
description: Create a numbered sprint, full, or checkpoint plan from the project's goals, task cards, and decisions.
---

# project-plan-create

Read [plan format](<.vaibe/packages/project-manager/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>).

1. Identify the project and planning horizon. Read its README, local instructions, relevant knowledge and recent meeting decisions, latest plan, and task inventory. Note stale estimates and unresolved dependencies. For a spec-driven project, use its current specification to identify the work needed for the target.
2. Choose the plan type, define its focus, order dependencies, and group executable tasks into baskets. Keep live blockers and decisions close to the top. Link tasks and attribute decisions to their sources. Identify any missing task cards.
3. Write the next numbered plan in `plans/`. Preserve older plans. Report the new link, top priorities, and decisions that require the user.

---
name: project-task-execute
description: Execute a selected task card, verify its requirements, and record versioned results and task status.
---

# project-task-execute

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>) and [project knowledge base](<.vaibe/packages/project-manager/rules/project-knowledge-base/RULE.md>).

1. Resolve the card and read its requirements, project-local instructions, dependencies, relevant knowledge, and previous results. Check that prerequisite artifacts exist and that the card is ready. Choose an execution plan proportional to the work and record meaningful checkpoints for long tasks.
2. Execute within the task's scope and follow its change specification when present. Record material deviations in the card before implementing them. Verify each acceptance criterion with relevant checks, including the actual user flow when it is part of the task. Record any unmet criteria, decisions, or review state. When producing task files, allocate the next `results/v{N}/` and preserve prior results. For structural changes, record `inline` and link to the changed files or verification.
3. Update the card according to its schema. Use the in-progress status when work starts. Record completion only when the result is delivered and verified and any required acceptance has been met. Use the status log for blockers and incomplete runs. Record the delivered paths and checks in `## Результаты выполнения`.
4. Report the outcome, evidence, and any outstanding review. Promote durable project findings into its knowledge base when useful beyond this task. In a spec-driven project, update the affected current spec at the relevant delivery checkpoint from verified behavior. Check the README, AGENTS.md, and relevant knowledge for statements that the delivered change made stale.

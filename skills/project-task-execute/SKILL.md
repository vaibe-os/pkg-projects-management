---
name: project-task-execute
description: Execute a selected task card, verify its requirements, and record versioned results and task status.
---

# project-task-execute

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>) and [project knowledge base](<.vaibe/packages/project-manager/rules/project-knowledge-base/RULE.md>).

1. Resolve the task. Read its `README.md`, `AGENTS.md`, and `vaibe.yaml`, plus project instructions, dependency manifests, relevant knowledge, and previous results. Check that prerequisite artifacts exist and the task is ready. Choose an execution plan proportional to the work.
2. Set the in-progress status in `vaibe.yaml` when work starts. Follow the task scope and change specification. Record material deviations or checkpoints in the README. Verify each acceptance criterion, including the actual user flow when applicable. Save task outputs under the next `results/v{N}/` and preserve prior results.
3. Record completion in `vaibe.yaml` only when the result is delivered, verified, and any required acceptance has been met. Set the delivered `result_version`, using `inline` for structural changes. In the README, use `## Статус` for blockers or incomplete runs and `## Результаты выполнения` for delivered paths and checks.
4. Report the outcome, evidence, and any outstanding review. Promote durable project findings into its knowledge base when useful beyond this task. In a spec-driven project, update the affected current spec at the relevant delivery checkpoint from verified behavior. Check the README, AGENTS.md, and relevant knowledge for statements that the delivered change made stale.

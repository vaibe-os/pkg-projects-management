---
name: project-task-execute
description: Execute a selected task card, verify its requirements, and record versioned results and task status.
---

# project-task-execute

Consult `vaibe schema show Task` for allowed codes, defaults and titles. Preserve existing codes in read-only reports. Validate edited manifests with `vaibe schema validate`.


Read [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>) and [project knowledge base](<.vaibe/packages/project-management/rules/project-knowledge-base/RULE.md>).

1. Resolve the task. Read project and task instructions first, then its `README.md` and `vaibe.yaml`. Use the user's request to distinguish execution from discussion, review, or rehearsal. A title, an open status, or a proposed next step does not authorize execution.

   - For both readiness checks and execution, identify the working copy and permitted actions. Check required sources, relevant knowledge, previous results, and dependency outputs within those limits. Resolve task IDs across live and archived tasks. For each gap, identify the missing, restricted, or unchecked input, the affected step, and what would unblock it.
   - For a check or discussion, report findings in chat and stop. If asked to save the review, write only the requested report. Leave the card, plan, assignments, and results unchanged.
   - A direct instruction to start a ready task is sufficient within its scope. Do not ask for the same permission again. Honor separate approvals for restricted actions. Do not start blocked work, create a second working copy, or bypass a restriction. Choose an execution plan proportional to the work.

2. When authorized work starts, set the in-progress status in `vaibe.yaml` if the project and card permit it. Limit all writes to the authorized scope. Follow the task scope and change specification. Record material deviations or checkpoints in the README. Verify each acceptance criterion, including the actual user flow when applicable. Save task outputs under the next `results/v{N}/` and preserve prior results.
3. Record completion in `vaibe.yaml` only when status changes are allowed, the result is delivered and verified, and any required acceptance has been met. Set the delivered `result_version`, using `inline` for structural changes. In the README, use `## Статус` for blockers or incomplete runs and `## Результаты выполнения` for delivered paths and checks.
4. Report the outcome, evidence, and any outstanding review. Promote durable project findings into its knowledge base when useful beyond this task. In a spec-driven project, update the affected current spec at the relevant delivery checkpoint from verified behavior. Check the README, AGENTS.md, and relevant knowledge for statements that the delivered change made stale.

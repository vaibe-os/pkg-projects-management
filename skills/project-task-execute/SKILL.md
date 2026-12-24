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

2. Show the plan, checks and decisions that affect scope. Reuse the requested mode. If unknown, offer step-by-step (agree on each consequential approach), autonomous (proceed to human review) or a custom boundary. Wait for the mode, never repeat a granted start. Neither mode grants permission to publish. Keep confirmed choices, remaining work and review state in the authorized task record. On return resume the first unresolved decision, including review of an existing version.
3. Set `in-progress` when authorized work begins. Verify each criterion including the real user flow where applicable. Save the next version, preserve earlier versions and follow the task format review protocol. Show a direct link, scope, limitations and evidence before asking the reviewer to accept, request changes or defer. **Stop before closure.** Questions are not decisions. On revisions record feedback, save a new version, explain changes and ask about that version. A separate sender may still need to accept the result in their own instance.

4. Report the outcome, evidence, and any outstanding review. Promote durable project findings into its knowledge base when useful beyond this task. In a spec-driven project, update the affected current spec at the relevant delivery checkpoint from verified behavior. Check the README, AGENTS.md, and relevant knowledge for statements that the delivered change made stale.

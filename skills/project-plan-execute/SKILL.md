---
name: project-plan-execute
description: Execute a project plan iteratively, choosing ready tasks in priority order and keeping task cards and the plan current.
---

# project-plan-execute

Read [plan format](<.vaibe/packages/project-management/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>).

Start only when asked to execute the plan. For a review or readiness check, perform the checks in step 1, report findings in chat, and stop without changing the plan or cards. Respect project instructions, card restrictions, and any separate approvals throughout execution.

1. Resolve the specified plan or the project's latest numbered plan. Retain its exact path throughout execution. Read the actionable tasks' manifests, READMEs, and `AGENTS.md` files. Check required inputs and dependency outputs across projects, including archived tasks. Identify the highest-priority ready task within scope. Report missing and restricted inputs separately.
2. When authorized, execute the selected ready task using the `project-task-execute` workflow. Verify the deliverable, update task state in its manifest, and record the outcome in its README. If plan edits are in scope, check that the selected path is still the latest numbered plan before saving. Only then use `project-plan-update` on that same file and keep completed tasks linked in its log. If a newer plan exists, report the mismatch and leave both plans unchanged.
3. Re-read state before choosing the next ready task. Skip blocked, held, refused, or already delivered tasks. Continue with independent work when one item blocks. Pause when a dependency, decision, or permission prevents further in-scope work, or when the user asks to stop.
4. Report completed tasks and evidence, remaining work, and the exact blocker or decision for each deferred task. Keep task and plan state sufficient to resume from disk.

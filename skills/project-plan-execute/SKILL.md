---
name: project-plan-execute
description: Execute a project plan iteratively, choosing ready tasks in priority order and keeping task cards and the plan current.
---

# project-plan-execute

Read [plan format](<.vaibe/packages/project-manager/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>).

1. Resolve the specified plan or the project's latest numbered plan. Read the actionable tasks' manifests and READMEs, including dependencies across projects. Start with the highest-priority ready task and respect the plan's scope.
2. Execute one task using the `project-task-execute` workflow. Verify the deliverable, update task state in its manifest, and record the outcome in its README. Update the same plan using `project-plan-update`, keeping completed tasks linked in its log.
3. Re-read state before choosing the next ready task. Skip blocked, held, refused, or already delivered tasks. Continue with independent work when one item blocks. Pause when a dependency, decision, or permission prevents further in-scope work, or when the user asks to stop.
4. Report completed tasks and evidence, remaining work, and the exact blocker or decision for each deferred task. Keep task and plan state sufficient to resume from disk.

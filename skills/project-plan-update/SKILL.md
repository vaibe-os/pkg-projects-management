---
name: project-plan-update
description: Actualize the latest existing project plan in place using current task outcomes, priorities, and decisions.
---

# project-plan-update

Read [plan format](<.vaibe/packages/project-management/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>).

Read the project instructions. For discussion or review, report differences and missing evidence in chat and stop without changing the plan or tasks. A direct request to update the plan is sufficient within those instructions. Updating the plan does not authorize task execution.

Find the highest numbered plan in the selected project's `plans/`. If asked to update a different snapshot, report the mismatch and leave both files unchanged. If no plan exists, report that the project needs its first plan and use `project-plan-create` only if the user requested creation. Keep the existing filename, number, and planning horizon unless the user changes the horizon.

Check the instructions, required inputs, and dependency outputs of the tasks under consideration. Flag missing sources and access restrictions separately. Reconcile the plan's focus with current task manifests, the README goal, recent decisions, and the requested changes. Move closed tasks and settled decisions out of live sections and into the change log with links to task READMEs or decision sources. Add the focus reminder from the plan format if it is missing. Keep active dependencies and next steps visible, and preserve earlier history. Save the updated plan in place and report what changed.

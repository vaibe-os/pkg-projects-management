---
name: project-plan-update
description: Actualize the latest existing project plan in place using current task outcomes, priorities, and decisions.
---

# project-plan-update

Read [plan format](<.vaibe/packages/project-manager/rules/project-plan-format/RULE.md>) and [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>).

Find the highest numbered plan in the selected project's `plans/`. If none exists, report that the project needs its first plan and use `project-plan-create` only if the user requested creation. Keep the existing filename, number, and planning horizon unless the user changes the horizon.

Reconcile its focus with current task manifests, the README goal, recent decisions, and the requested changes. Move closed tasks and settled decisions out of live sections and into the change log with links to task READMEs or decision sources. Add the focus reminder from the plan format if it is missing. Keep active dependencies and next steps visible, and preserve earlier history. Save the updated plan in place and report what changed.

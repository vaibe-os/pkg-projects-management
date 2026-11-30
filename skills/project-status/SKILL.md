---
name: project-status
description: Report the current status of one vAIbe OS project or all active projects when no name is given.
---

# project-status

Read [project structure](<.vaibe/packages/project-manager/rules/project-structure/RULE.md>) and [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>).

For a named project, read its `vaibe.yaml`, README, latest numbered plan when present, and task manifests. Without a project name, scan all active project directories and give one compact row per project. Include the goal or phase, task counts by status, active blockers or decisions, and the next tracked priorities. In a single-project report, link to the relevant task READMEs and show evidence gaps.

Read task state from `vaibe.yaml`. Keep archived task counts separate from the active workload and include archived tasks for dependency lookup. Flag duplicate IDs, missing or unreadable manifests, and delivered file results that cannot be found. A result directory alone does not close a task. Report in chat unless asked to save a report.

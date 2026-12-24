---
name: project-status
description: Report the current status of one vAIbe OS project or all active projects when no name is given.
---

# project-status

Consult `vaibe schema show Project` and `vaibe schema show Task` for allowed codes, defaults and titles. Preserve existing codes in read-only reports. Validate edited manifests with `vaibe schema validate`.


Read [project structure](<.vaibe/packages/project-management/rules/project-structure/RULE.md>) and [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>).

For a named project, read its `vaibe.yaml`, README, latest numbered plan when present, and task manifests. Without a project name, scan all active project directories and give one compact row per project. Include the goal or phase, task counts by status, active blockers or decisions, and the next tracked priorities. In a single-project report, link to the relevant task READMEs. Read project and task instructions before checking sources. If work is being transferred, identify the working copy from the available evidence and flag any unresolved handoff. Do not infer a handoff from the presence or status of a copy.

For each reported blocker, identify the affected task, the required source or dependency output, what could be verified, and what is needed next. Distinguish missing files from restricted access and checks not run. Respect source restrictions and keep private contents out of the report.

Read task state from `vaibe.yaml`. Keep archived task counts separate from the active workload and include archived tasks for dependency lookup. Flag duplicate IDs, missing or unreadable manifests, and delivered file results that cannot be found. Read the latest review and its evidence from the task. Link the exact result. Distinguish pending, changes requested and explicitly accepted by the named reviewer. A completed legacy status without evidence means acceptance is unverified. A folder, tests, a delivery receipt or a merged proposal cannot establish acceptance. Report in chat unless asked to save a report. Saving a report does not authorize changes to plans, cards, or assignments.

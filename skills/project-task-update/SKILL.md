---
name: project-task-update
description: Revise an existing task card's brief, requirements, acceptance criteria, or dependencies without recreating the card.
---

# project-task-update

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>). Resolve the task by folder path or project and ID. Read its `README.md`, `AGENTS.md`, and `vaibe.yaml`, plus any evidence or neighboring tasks needed to understand the update.

Edit the affected README sections in place. Update `vaibe.yaml` for changes to metadata such as priority, ownership, or dependencies. Resolve new assignees and reviewers against the project's `members` list. Use `project-membership` for a confirmed addition before changing the assignment. Update `AGENTS.md` when task-specific execution instructions change. Preserve the ID, unrelated wording, result history, and existing evidence links. For a meaningful change in scope, capture the decision and revise acceptance criteria in the README. Verify the YAML and links, then report what changed and any unresolved conflict with earlier requirements.

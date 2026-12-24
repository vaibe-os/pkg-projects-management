---
name: project-task-update
description: Revise an existing task card's brief, requirements, acceptance criteria, or dependencies without recreating the card.
---

# project-task-update

Consult `vaibe schema show Task` for allowed codes, defaults and titles. Preserve existing codes in read-only reports. Validate edited manifests with `vaibe schema validate`.


Read [task format](<.vaibe/packages/project-management/rules/project-task-format/RULE.md>). Resolve the task by folder path or project and ID. Read project and task instructions before consulting its `README.md`, `vaibe.yaml`, and any supporting evidence or neighboring tasks allowed within that scope.

Identify the working copy before editing. For a discussion or check, report proposed changes and missing evidence in chat. Leave the card, membership, and assignments unchanged. On a direct update request, apply only the requested edits that the project and card permit. Do not start execution or create another working copy.

Before a requested closure verify the exact version, human reviewer and recorded evidence under the task format rule. If evidence is missing, keep review pending. Edit the affected README sections in place. Update `vaibe.yaml` for changes to metadata such as priority, ownership, or dependencies. Resolve new assignees and reviewers against the project's `members` list. Use `project-membership` for a confirmed addition before changing the assignment. Update `AGENTS.md` when task-specific execution instructions change. Preserve the ID, unrelated wording, result history, and existing evidence links. For a meaningful change in scope, capture the decision and revise acceptance criteria in the README. Verify the YAML and links, then report what changed and any unresolved conflict with earlier requirements.

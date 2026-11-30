---
name: project-task-update
description: Revise an existing task card's brief, requirements, acceptance criteria, or dependencies without recreating the card.
---

# project-task-update

Read [task format](<.vaibe/packages/project-manager/rules/project-task-format/RULE.md>). Resolve the card by path or project and ID. Read the full card, including its schema, and inspect any evidence or neighboring cards needed to understand the update.

Edit the affected sections in place. For prose changes, match text within the body after the frontmatter delimiter. Preserve the ID, schema, unrelated wording, result history, and existing evidence links. Update machine-readable fields in their existing format when the user changes a priority, owner, or dependency. Keep legacy mirrors in sync and use the project's vocabulary when it declares one. For a meaningful change in scope, capture the new decision and revise the acceptance criteria or change specification. Re-read the card to check its YAML and that the required headings and links survived. Report what changed and call out any unresolved conflict with earlier requirements.

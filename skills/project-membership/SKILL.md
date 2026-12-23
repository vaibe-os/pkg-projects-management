---
name: project-membership
description: List, add, or remove project members and synchronize the project's manifest, README.md, and AGENTS.md.
---

# project-membership

Read the [project structure](<.vaibe/packages/project-management/rules/project-structure/RULE.md>),
the [member format](<.vaibe/packages/project-management/rules/project-member-format/RULE.md>),
and the core [interactive user input rule](<.vaibe/packages/core/rules/interactive-patterns/RULE.md>).

1. Resolve the project and read its `vaibe.yaml`, `README.md`, and `AGENTS.md`. Determine whether the user wants to list, add, or remove members. Use the harness's native question tool for missing choices. For a list request, show the usernames and names from their member cards and leave the files untouched.
2. Before updating a project whose manifest lacks a list, start with `vaibe-os`. Review the existing project documents and task assignments, and confirm any human usernames you need to resolve. When an existing assignment identifies the built-in agent as `vAIbe-OS`, save its username as `vaibe-os`. For additions, look up each username in the instance's `members/` directory. When the participant has no card, use `project-member-create` to collect the required details and create it. Add each username once.
3. For removals, keep `vaibe-os` in the project. Check active and archived task manifests for the username in `assignee` and `reviewer`. If a task still uses that username, show the affected tasks and ask which remaining member should take over, or whether the field should be cleared. Use `не назначен` for an unassigned task and `null` for no reviewer. Apply only confirmed task changes before removing the membership. Keep the instance-level member card available to other projects.
4. Save the updated `members` list in the project manifest. Synchronize the participants section in both `README.md` and `AGENTS.md`, preserving other content. Show the same ordered list in both places using each member's display name, username, and a relative link to their card.
5. Verify the three project files agree and task assignments still resolve to project members. Report what changed.

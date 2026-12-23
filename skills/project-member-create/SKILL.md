---
name: project-member-create
description: Create an internal or external participant record in the instance's members directory.
---

# project-member-create

Read the [member format](<.vaibe/packages/project-management/rules/project-member-format/RULE.md>)
and the core [interactive user input rule](<.vaibe/packages/core/rules/interactive-patterns/RULE.md>).

1. Find the instance root and look for the participant in `members/` by username and full name. Reuse an existing record when it belongs to the same person. The `vaibe-os` username belongs to the built-in agent.
2. Confirm any missing first name, last name, username, or relationship to the instance using the harness's native question tool. Choose `internal` or `external` based on that relationship. Record confirmed contact details when supplied and use `contacts: []` otherwise.
3. Create `members/{username}/vaibe.yaml`, `README.md`, and `AGENTS.md` together using the member format. Keep contextual prose in the README and field values in the manifest. Use the user's language for the Markdown prose.
4. Verify the username matches the directory and all three files exist. If the user also asked to add the member to a project, continue with `project-membership` for that project. Report the record path.

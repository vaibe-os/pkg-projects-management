---
name: project-create
description: Create a new vAIbe OS project with its README, visibility, and canonical folders.
---

# project-create

Read [project structure](<.vaibe/packages/project-manager/rules/project-structure/RULE.md>).

1. Resolve the display name, short English directory slug, short description, goal, and visibility. Use team visibility by default and preserve established brand names in the display name. Check for an existing project or an archived project of the same name before creating anything.
2. For a personal project, verify that Git ignores its path before creating project files.
3. Create the required directories and a README with the visibility, description, goal, known resources, and dated metadata. Add details supported by the request. Record unknowns only when they affect the next step. Report the new path and visibility.

---
name: project-create
description: Clarify a new vAIbe OS project's purpose, then create its manifest, README.md, AGENTS.md, and canonical subdirectories.
---

# project-create

Batch independent reads of the applicable rules, schema and project files.
Reuse the current project inventory. Recheck mutable IDs immediately before
writing. Create the authorized files together and validate them in one pass.
Do not enumerate unrelated projects or repeat a completed check.

Consult `vaibe schema show Project` for allowed codes, defaults and titles. Preserve existing codes in read-only reports. Validate edited manifests with `vaibe schema validate`.


Read [project structure](<.vaibe/packages/project-management/rules/project-structure/RULE.md>).
Follow the core [interactive user input rule](<.vaibe/packages/core/rules/interactive-patterns/RULE.md>) for every clarification.
Use [project file outlines](references/project-files.md) when writing the three root files.

1. Clarify the project before creating files. If the user gave only a name, call the harness's native question tool to clarify what the project is about and what outcome they want. Group the unanswered questions in one call when supported. Use the core rule's fallback when the tool is unavailable or cannot collect the remaining answer. Ask only for information the user has not already provided. Wait for the reply when the purpose or outcome is unclear. A name alone is insufficient to start scaffolding.
2. Resolve the path under `projects/`. If the user supplied a project name, reuse it as the directory name unless they provided a separate one. For example, “Создай проект База клиентов” followed by the project brief leads to `projects/База клиентов/`. Choose an English kebab-case name only when the user leaves naming to you. Check for a matching active or archived project before writing.
3. Create `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. Put a `.gitkeep` in each empty required directory so it survives a Git checkout. At the project root, put the name, creation date, status, parent, and `members` list in `vaibe.yaml`. Include `vaibe-os` and any other confirmed member usernames. Use `project-member-create` for confirmed participants who need a record. Write `README.md` with the confirmed description, goal, and known resources. Write `AGENTS.md` with links to the README and manifest, instructions for using the project directories, and confirmed project-specific conventions. Include the same list of members and relative links in both Markdown files.
4. Verify that all three files and required directories exist under the intended name, the manifest parses as a Project, and the members match in the manifest and both Markdown files. Report the project path and links to the three files.

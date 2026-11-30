---
name: project-create
description: Clarify the purpose of a new vAIbe OS project, then create its folder, README.md, AGENTS.md, and canonical subdirectories.
---

# project-create

Read [project structure](<.vaibe/packages/project-manager/rules/project-structure/RULE.md>).
Follow the core [interactive user input rule](<.vaibe/packages/core/rules/interactive-patterns/RULE.md>) for every clarification.
Use [project file outlines](references/project-files.md) when writing the two root Markdown files.

1. Clarify the project before creating files. If the user gave only a name, call the harness's native question tool to clarify what the project is about, what outcome they want, and whether it is personal or team work. Group the unanswered questions in one call when supported. Use the core rule's fallback when the tool is unavailable or cannot collect the remaining answer. Offer team visibility as the default. Ask only for information the user has not already provided. Wait for the reply when the purpose or outcome is unclear. A name alone is insufficient to start scaffolding.
2. Resolve the path under `projects/`. If the user supplied a project name, reuse it as the directory name unless they provided a separate one. For example, “Создай проект База клиентов” followed by the project brief leads to `projects/База клиентов/`. Choose an English kebab-case name only when the user leaves naming to you. Check for a matching active or archived project before writing. For a personal project, verify that Git ignores its path before creating project files.
3. Create `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. At the project root, write `README.md` with the confirmed description, goal, visibility, known resources, and metadata. Write `AGENTS.md` alongside it with a relative link to `README.md`, instructions for using the project directories, and any confirmed project-specific conventions.
4. Verify that both Markdown files exist, contain the project brief or working instructions respectively, and that all required directories exist under the intended name. Report the project path, links to both files, and visibility.

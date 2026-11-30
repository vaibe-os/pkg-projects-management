# Project structure

Store projects in `projects/{project-name}/`. Built-in directory names are English. User-supplied names for projects, tasks, and topic folders may use any language. Preserve the wording, script, case, and spaces of an explicitly supplied name, including Russian. Use lowercase English kebab-case when choosing a directory name yourself. Honor a separately requested directory name and use the display name in the README. If a name contains a path separator or a Windows-invalid character (`< > : " / \ | ? *` or a control character), agree on a valid alternative with the user.

Each working project has `README.md` and `AGENTS.md` at its root, alongside `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. Create both Markdown files during project creation. Create `plans/` when the project starts planning. Use `meetings/` for meeting records and `source-materials/` for original documents, mockups, and other inputs.

Start the README with the project name and `**Видимость:** командный` or `**Видимость:** личный`. Keep the short description in `## Описание`, the goal and context in `## О проекте`, useful links in `## Ресурсы`, and the date, status, and parent project in `## Метаданные`. As information becomes available, add the problem and approach, functionality, runbooks, version history, and the knowledge-base index. Refer to credentials by name only.

Use the project-root `AGENTS.md` for instructions that apply to work within the project. Give agents a relative link to `README.md` for context. Point them to the task, plan, and knowledge directories and record any confirmed project-specific scope, constraints, or verification commands. If the project has no special conventions yet, the links and instructions for using the project directories are enough.

Keep the README as an index for people and AGENTS.md as a short reading order and working agreement for agents. Link to the document that owns each fact. Use task cards for delivery state and meeting records for meeting history. After work changes a documented fact, revise the stale statement at its source.

Team projects are tracked in Git. For a personal project, verify that an existing ignore pattern covers it or exclude its exact path in Git's local exclude file. Use `git rev-parse --git-path info/exclude` to locate that file. Keep private project names out of tracked ignore files.

Archived projects live under `projects/_archive/`. Include them in searches and reports only when explicitly requested. Read project-local instructions before changing an existing project.

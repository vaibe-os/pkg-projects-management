# Project structure

Store projects in `projects/{project-slug}/`. Use a short English slug in lowercase kebab-case for the directory. Keep the project's display name in the README. Avoid Windows-invalid path characters (`< > : " / \ | ? *` and control characters).

Each working project has `README.md`, `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. Create `plans/` when the project starts planning. Use `meetings/` for meeting records and `source-materials/` for original documents, mockups, and other inputs.

Start the README with the project name and `**Видимость:** командный` or `**Видимость:** личный`. Keep the short description in `## Описание`, the goal and context in `## О проекте`, useful links in `## Ресурсы`, and the date, status, and parent project in `## Метаданные`. As information becomes available, add the problem and approach, functionality, runbooks, version history, and the knowledge-base index. Refer to credentials by name only.

Team projects are tracked in Git. For a personal project, verify that an existing ignore pattern covers it or exclude its exact path in Git's local exclude file. Use `git rev-parse --git-path info/exclude` to locate that file. Keep private project names out of tracked ignore files.

Archived projects live under `projects/_archive/`. Include them in searches and reports only when explicitly requested. Read project-local instructions before changing an existing project.

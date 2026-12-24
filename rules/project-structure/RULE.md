# Project structure

Store projects in `projects/{project-name}/`. Built-in directory names are English. User-supplied names for projects, tasks, and topic folders may use any language. Preserve the wording, script, case, and spaces of an explicitly supplied name, including Russian. Use lowercase English kebab-case when choosing a directory name yourself. Honor a separately requested directory name and use the display name in the README. If a name contains a path separator or a Windows-invalid character (`< > : " / \ | ? *` or a control character), agree on a valid alternative with the user.

Each working project has `vaibe.yaml`, `README.md`, and `AGENTS.md` at its root, alongside `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. Create all three files during project creation. Create `plans/` when the project starts planning. Use `meetings/` for meeting records and `source-materials/` for original documents, mockups, and other inputs.

Store the project name, creation date, current status, optional parent project, and the `members` list in `vaibe.yaml` using `schema.kind: Project` and `schema.version: 1.0`. Use the parent project's directory name as `parent` when confirmed. Start the README with the display name. Keep the short description in `## Описание`, the goal and context in `## О проекте`, and useful links in `## Ресурсы`. Add the problem and approach, functionality, runbooks, version history, and the knowledge index as information becomes available. Refer to credentials by name only. Read and update project metadata in the manifest.

Use the project-root `AGENTS.md` for instructions that apply to work within the project. Give agents a relative link to `README.md` for context. Point them to the task, plan, and knowledge directories and record any confirmed project-specific scope, constraints, or verification commands. If the project has no special conventions yet, the links and instructions for using the project directories are enough.

Keep the README as an index for people and AGENTS.md as a short reading order and working agreement for agents. Link to the document that owns each fact. Use task cards for delivery state and meeting records for meeting history. After work changes a documented fact, revise the stale statement at its source.

Save project participants as an ordered list of unique member usernames under `members` in the project manifest. New projects start with `members: [vaibe-os]` and include any additional confirmed participants. Keep `vaibe-os` in every project. The project AGENTS.md links the full ordered list to member READMEs. For the project README filter the project's list to actual people, excluding `vaibe-os` and service identities. If at least two people remain, put their names, usernames and relative links under `## Участники` directly below the title. Otherwise omit that section. Recompute on every membership change. Follow the [project member format](.vaibe/packages/project-management/rules/project-member-format/RULE.md) and use `project-membership` to update the three project files together.

Track project directories in the instance repository. Anyone with access to that repository can read its projects.

Archived projects live under `projects/_archive/`. Include them in searches and reports only when explicitly requested. Read project-local instructions before changing an existing project.

Use `vaibe schema show Project` for fields and stored codes. Show localized titles in reports. Check saved manifests with `vaibe schema validate`.

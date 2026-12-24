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

1. Apply core mentorship even when the user has not named this skill. Establish what they want to decide, how they work today and the first useful result. A subject plus a verb ("create a project for personal finances") leaves all three open. Before writing anything, use selectable outcomes such as planning bills, seeing spending by category or checking the balance until payday. Include help choosing and free input. Ask about their existing method (bank app, notes, nothing yet) only if unknown. If they are unsure, start with the last situation where they needed an answer. Confirm consequential inferences. Wait through pauses and reuse partial replies. Keep planning in chat until the purpose is clear. A precise instruction already answering these points needs no extra approval. A project does not imply a CSV, ledger, new data model or task.

2. Resolve the path under `projects/`. If the user supplied a project name, reuse it as the directory name unless they provided a separate one. For example, “Создай проект База клиентов” followed by the project brief leads to `projects/База клиентов/`. Choose an English kebab-case name only when the user leaves naming to you. Check for a matching active or archived project before writing.
3. Create `tasks/`, `meetings/`, `source-materials/`, and `knowledge-base/`. Put a `.gitkeep` in each empty required directory so it survives a Git checkout. At the project root, put the name, creation date, status, parent, and `members` list in `vaibe.yaml`. Include `vaibe-os` and any other confirmed member usernames. Use `project-member-create` for confirmed participants who need a record. Write `README.md` with the confirmed description, goal, and known resources. Write `AGENTS.md` with links to the README and manifest, instructions for using the project directories, and confirmed project-specific conventions. Keep the full member list in AGENTS.md. In the README show only people according to the project structure rule.

4. Verify that all three files and required directories exist under the intended name, the manifest parses as a Project, and the participant lists follow their respective visibility rules. Give a direct link to the project README and explain what the person can do there. Offer settings only on request. Suggest one first task and its observable result based on the confirmed goal. Offer to create the card, refine it or defer. A deferral leaves no task. On approval use project-task-create once. Start execution only when requested.

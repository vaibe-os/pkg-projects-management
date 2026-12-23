# Project meeting structure

Keep one directory per meeting under `projects/{project-name}/meetings/`. For a new meeting, use `Meeting {N}. {DD.MM.YYYY} - {title}/`. Use the next project-local meeting number and the meeting date. Preserve the user's title, including Cyrillic when supplied. Compare date and topic with existing records before allocating a new directory. Keep existing meeting paths when updating a record.

| File | Contents |
| --- | --- |
| `agenda.md` | Meeting objective, discussion questions, and preparation, when available |
| `transcript.md` | Transcript supplied by the recording workflow, when available |
| `summary.md` | Project, date, participants if known, source link, concise outcomes, decisions, risks, next steps, and open questions |
| `tasks.md` | Action items with their confirmed owner and deadline when known, plus links to existing or created task cards |

Store supporting files beside the record. Create files only when their material exists. Link a meeting action item to `tasks/{NUM}-{task-name}/README.md` when it has a task. Its live status belongs in the task's `vaibe.yaml`.

When a recorded participant has a [member record](.vaibe/packages/project-management/rules/project-member-format/RULE.md), link to its README from the meeting summary.

Example: `projects/База клиентов/meetings/Meeting 3. 30.11.2026 - Планирование импорта/summary.md`.

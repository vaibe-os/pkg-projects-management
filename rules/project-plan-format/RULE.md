# Project plan format

Store snapshots under `projects/{project-name}/plans/План - {N} - {DD.MM.YYYY} - {TITLE}.md`. Select the latest plan by the highest numeric N. Create a new number for a new snapshot. When explicitly asked to actualize a plan, edit the latest snapshot in place and preserve its path and number.

Choose a sprint plan for near-term work, a full plan for a new phase or strategic review, or a checkpoint for a milestone. Use a project template when available. Start with a brief TL;DR covering the goal, current focus, and any live blocker. Follow with live decisions and blockers, actionable focus, unresolved questions with owners, a compact change log, and the backlog.

Group actionable work by theme. Separate product and technical streams when the project has both. Rank work by contribution to the project goal. Link to the task README with a relative Markdown link, for example `[014](<../tasks/014-release-checklist/README.md>)`. Read task status and dependencies from the adjacent `vaibe.yaml`. Put prerequisites before dependent work and flag priorities without a task.

Keep settled decisions and completed work in the log. When a task closes, move its linked entry out of the active focus and into the log. Put this reminder immediately above the focus section so it stays visible when the plan is edited:

```markdown
<!-- Keep only actionable tasks in this section. Move closed tasks to the change log with their links. -->
```

Keep project status in the task cards and use the plan to organize what happens next.

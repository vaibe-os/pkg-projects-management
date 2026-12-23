# Project knowledge base

Use `projects/{project-name}/knowledge-base/` for durable information specific to a project, such as decisions in force, confirmed domain facts, constraints, and operating references. Use the root `knowledge-base/` for material shared across projects. Preserve user-supplied topic folder names and default to English slugs when choosing them yourself. Use descriptive filenames.

Keep original sources under `source-materials/`, meeting evidence under `meetings/`, and task deliverables in the task's `results/`. When promoting a finding into the knowledge base, link the source, state what is verified, and update the project's knowledge index when present.

Keep superseded material in the relevant `knowledge-base/superseded/`, with a reason and a pointer to its replacement. Read or search that area only when the user asks for historical material. Keep private cross-project knowledge under `knowledge-base/private/` and verify that Git ignores it.

For a spec-driven project, keep the target product and technical design distinct from the current contract under `knowledge-base/specification/`. Capture accepted decisions in numbered records under `knowledge-base/decisions/`, with the date, rationale, source, and links between superseding decisions. Keep proposals in task cards until their changes are accepted and delivered. Then update the affected current spec in place from verified behavior. The task and decision records retain the history. Apply this convention when the project already uses it or the user requests it.

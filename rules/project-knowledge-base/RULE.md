# Project knowledge base

Use `projects/{project-slug}/knowledge-base/` for durable information specific to a project, such as decisions in force, confirmed domain facts, constraints, and operating references. Use the root `knowledge-base/` for material shared across projects. Use English slugs for topic directories and descriptive filenames.

Keep original sources under `source-materials/`, meeting evidence under `meetings/`, and task deliverables in the task's `results/`. When promoting a finding into the knowledge base, link the source, state what is verified, and update the project's knowledge index when present.

Keep superseded material in the relevant `knowledge-base/superseded/`, with a reason and a pointer to its replacement. Read or search that area only when the user asks for historical material. Keep private cross-project knowledge under `knowledge-base/private/` and verify that Git ignores it.

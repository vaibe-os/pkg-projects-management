# Project management for vAIbe-OS

[![Latest release](https://img.shields.io/github/v/release/vaibe-os/project-management)](https://github.com/vaibe-os/project-management/releases/latest) ![Build not configured](https://img.shields.io/badge/build-not_configured-lightgrey)

Keep projects, tasks, plans and meeting notes in your instance.
Each project identifies its participants. The README lists people when at least two participate. Results stay open until a person accepts the exact version. See the [review protocol](rules/project-task-format/RULE.md#review-protocol). A task records who owns the work and where to find the result.

## Install

Run these commands from an existing [vAIbe-OS instance](https://github.com/vaibe-os/core#create-an-instance) with Git and the CLI installed.

```sh
vaibe package install github.com/vaibe-os/project-management@v0.2.0
vaibe instance guards
```

## Try a task

Ask your agent to create a project called “First week” and a task to draft a welcome note.
Check the new folder under `projects/`. The project and task each have a `vaibe.yaml` manifest and a `README.md`.
Run `vaibe schema validate` after editing manifests.

See the [project structure](rules/project-structure/RULE.md), [task format](rules/project-task-format/RULE.md) and [planning rules](rules/project-plan-format/RULE.md).

[Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md) · [MIT license](LICENSE)

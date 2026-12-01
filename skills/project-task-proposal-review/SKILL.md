---
name: project-task-proposal-review
description: Present an inbound task proposal to the user, confirm their decision, and send the outcome to the original sender.
---

# Review an incoming task proposal

Use `vaibe message inbox` to find `project-manager/task.proposal` version 1.
Read the selected proposal with
`vaibe message show --sender <sender> <message-id>`. Present the sender, title,
expected outcome, and acceptance criteria as proposed work. Use the active
harness's native question tool to offer acceptance, rejection, or deferral.
Leave deferred proposals unchanged.

- On rejection, queue a result payload `{"decision":"rejected"}`. Include an
  explanation only if the user approves sharing it.
- On acceptance, confirm the local project with the user, then run
  `vaibe message claim --sender <sender> --project "<project>" <message-id>`
  before creating anything. When a proposal is already marked `reviewing`,
  keep its recorded project. Ask whether to resume after confirming that no
  other session is working on it.
- Search the selected project's live and archived task manifests for the
  same `source_message.sender` and `source_message.message_id`. Reuse an existing
  match. If there is none, follow `project-task-create` and record that
  `source_message` pair in the task's `vaibe.yaml` as part of task creation.
  Verify the manifest, README, and AGENTS.md before reporting acceptance.

Pass the result JSON on stdin to
`vaibe message decide --sender <sender> --package project-manager --type task.proposal.result --version 1 --file - <message-id>`.
For acceptance, include `decision: "accepted"`, the project directory name in
`project`, and the local task number in `task_id`. The CLI attaches the linked
message ID and queues the reply. Do not execute the newly created task as
part of this workflow.

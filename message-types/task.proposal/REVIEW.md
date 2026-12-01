# Handle a task proposal

Use this guide from the core `network-inbox` skill. Show the sender, title,
expected outcome, and acceptance criteria. Ask the receiving user whether to
accept, reject, or defer the proposal via the native question tool. Reuse a
decision already made for this message. Leave deferred proposals pending.

## Review and create work

- On rejection, prepare `{"decision":"rejected"}`. Include an explanation
  only if the user approves sharing it. In a team clone, claim the message
  before replying.
- On acceptance, confirm the local project with the user, then run
  `vaibe message claim --sender <sender> --project "<project>" <message-id>`
  before creating anything. Keep the recorded project when resuming. In a
  team clone, retain the returned lease token, renew it during long work,
  and resume only after acquiring a current lease.
- Search the selected project's live and archived task manifests for the
  same `source_message.sender` and `source_message.message_id`. In a team
  clone, check both the local and shared branches, and any known branch or
  pull request for this message. If using a dedicated branch, use a stable
  name such as `vaibe/message/<sender>/<message-id>` so another reviewer can
  find it. Reuse an existing match. Otherwise, follow `project-task-create`
  and record the `source_message` pair in the task's `vaibe.yaml` at creation.
  Verify the manifest, README, and AGENTS.md before reporting acceptance.

## Reply

For acceptance, include `decision: "accepted"`, the project directory name
in `project`, and the local task number in `task_id`. Ask the receiving
user when to report the result. In a team clone, report the actual artifact
status as `draft`, `pull-request-open`, or `merged` in `artifact_status`,
with an approved link in `artifact_url` if available. Create commits and
pull requests through the project's normal Git workflow as authorized by
the receiving user. Do not execute the newly created task as part of this
workflow.

Show the exact payload and ask the user to approve sending it. Pass the
approved result JSON on stdin to
`vaibe message decide --sender <sender> --package project-manager --type task.proposal.result --version 1 --file - <message-id>`.
In a team clone, add `--lease <lease>` from `message claim`. The CLI
links the result to the proposal and queues it for the original sender.

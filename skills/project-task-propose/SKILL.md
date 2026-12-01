---
name: project-task-propose
description: Propose a task to another vAIbe-OS instance after the user confirms the recipient and exact scope.
---

# Send a task proposal

Use `vaibe network status` and the instance's `vaibe.yaml` to identify the local
network and its configured peers. Ask the user to select the recipient when
it is unclear. Assemble the exact proposed `title`, `expected_outcome`, and list
of `acceptance_criteria` using only details the user intends to share.

Show the recipient and payload. Use the native question tool to ask whether
to send, revise, or cancel. After approval, pass the JSON object on stdin to
`vaibe message send --package project-manager --type task.proposal --version 1 --file - <peer-id>`.
Pass the JSON as data without interpolating its values into shell code.

Report the message ID and queued status. Use `vaibe message outbox` to check
delivery and `vaibe message inbox` to look for a later `task.proposal.result`
whose `reply_to` matches the original sender and message ID.

# Answer a clarification

Show the complete question and identify the original proposal through
reply_to in the local outbox. Confirm the exact answer with the author.
Never access the requester's instance or include an instance link.
Claim the question ID, not the proposal. Send approved JSON
`{"text":"..."}` on stdin to
`vaibe message decide --sender <question-sender> --lease <lease> --package project-management --type task.proposal.answer --version 1 --file - <question-id>`.
Check delivery in the outbox. This leaves the original proposal open.

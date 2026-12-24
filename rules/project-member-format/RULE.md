# Project members

Store participants in `members/{username}/` at the instance root. Create one
record per person and reuse it across projects. Create `members/` when adding
the first record. Use the same username in the folder and the manifest. Choose
a unique username that works as a single portable path segment. When a supplied
username is taken or needs a different spelling for the path, confirm the
alternative with the user.

Installing the project-management package creates the built-in AI agent's card at
`members/vaibe-os/`. Keep its username reserved for vAIbe-OS. It is an
internal participant with an empty contact list.

Each member directory contains three files.

| File | Contents |
| --- | --- |
| `README.md` | Full name as the heading and any confirmed context about the person's project involvement. Link to relevant projects when known. |
| `AGENTS.md` | Instructions for working with the member record. Link to `README.md` for context and `vaibe.yaml` for the member's name, role, and contact details. |
| `vaibe.yaml` | Structured member metadata. Update the manifest when any of its fields change. |

```yaml
schema:
  kind: Member
  version: 1.0
username: maya-lin
first_name: Maya
last_name: Lin
role: internal
contacts:
  - channel: telegram
    contact: "@maya_example"
  - channel: email
    contact: "maya@example.com"
  - channel: github
    contact: "maya-example"
```

- Use `internal` for someone who works with this instance and `external` for
  someone outside the instance who participates in or is referenced by a project.
  The role describes the person's relationship to the instance.
- Put confirmed, project-relevant handles or addresses in `contacts`. Each
  item has a channel name and a contact value stored as a string. Use lowercase
  identifiers such as `telegram`, `email`, and `github`. Other channels are
  allowed. Use `contacts: []` when no details are available.
- Refer to participants by username in the project manifest. Link each member README from the project AGENTS.md. Apply the project structure rule to the human-facing roster. Reuse the same record
  in meeting notes when the participant is known.
- Create member records for project participation. Keep general contact
  collection and maintenance in the separate contacts extension.

For a new record, start `AGENTS.md` with relative links to the two sources:

```markdown
# Maya Lin — agent instructions

Read [README.md](README.md) for project context and [vaibe.yaml](vaibe.yaml)
for the member's details. Keep project context in the README and member
metadata in the manifest.
```

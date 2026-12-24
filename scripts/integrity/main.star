def report(errors, path, message):
    errors.append({"path": path, "message": message})

def card(errors, folder, kind):
    files = host("list", folder) or {}
    for name in ("README.md", "AGENTS.md", "vaibe.yaml"):
        if files.get(name) != False:
            report(errors, folder + "/" + name, "required regular file missing")
    if files.get("vaibe.yaml") != False:
        return {}
    doc = host("manifest", folder + "/vaibe.yaml")
    if doc.get("schema", {}).get("kind") != kind:
        report(errors, folder, "expected " + kind)
    if kind == "Member":
        return doc
    if kind == "Project":
        for name in ("tasks", "meetings", "source-materials", "knowledge-base"):
            if not files.get(name):
                report(errors, folder + "/" + name, "required directory missing")
    if files.get("README.md") == False:
        body = host("readme", folder + "/README.md").lower().splitlines()
        for line in body:
            if line.strip().startswith("## metadata") or line.strip().startswith("## метаданные"):
                report(errors, folder + "/README.md", "metadata belongs in vaibe.yaml")
        if body and body[0].strip() == "---":
            for line in body[1:]:
                if line.strip() == "---":
                    break
                if line.partition(":")[0].strip() in ["created", "status", "parent", "id", "project", "priority", "assignee", "reviewer", "completed", "result_version", "depends_on", "related_to", "tags"]:
                    report(errors, folder + "/README.md", "metadata belongs in vaibe.yaml")
    for key in ["description", "requirements", "context", "results", "instructions"]:
        if type(doc.get(key)) == "string" and doc[key].strip():
            report(errors, folder, key + " belongs in Markdown")
    sync = doc.get("plugins", {}).get("youtrack", {})
    if "base" in sync.get("sync", {}) and (sync.get("schema") != "v2" or "\\n" in json.encode(sync["sync"]["base"])):
        report(errors, folder, "invalid synchronization metadata")
    return doc

def version(name):
    return name.startswith("v") and name[1:].isdigit() and not name.startswith("v0")

def review(errors, loc, doc, results):
    state = doc.get("review") or {}
    selected = state.get("version")
    done = doc.get("status") in ["completed", "выполнена"]
    accepted = state.get("decision") == "accepted"
    if done != accepted or (done and (not selected or selected != doc.get("result_version") or not doc.get("completed"))):
        report(errors, loc, "completion requires acceptance of this exact version")
    if not done and doc.get("result_version") != None:
        report(errors, loc, "unaccepted version cannot be final")
    if state.get("decision") in ["accepted", "changes-requested"]:
        who = state.get("by", "").strip()
        if not who or who == "vaibe-os" or who != (doc.get("reviewer") or who) or not state.get("evidence", "").strip():
            report(errors, loc, "human review evidence required")
    if selected == "inline":
        body = host("readme", loc + "/README.md") or ""
        if not body.partition("## Результаты выполнения")[2].partition("\n## ")[0].strip():
            report(errors, loc, "document inline changes in the results section")
    elif selected and not results.get(selected):
        report(errors, loc, "reviewed version missing")

def tasks(errors, project, members, folder, seen, links, origins, inspect):
    for name, directory in (host("list", folder) or {}).items():
        if not directory or name == "000-archive":
            continue
        loc = folder + "/" + name
        number, _, title = name.partition("-")
        if len(number) < 3 or not number.isdigit() or not number.lstrip("0") or not title:
            report(errors, loc, "invalid task number")
            continue
        key = project + "/" + number.lstrip("0")
        if key in seen:
            report(errors, loc, "duplicate task number")
        seen[key] = True
        t = card(errors, loc, "Task")
        if t.get("id") != number or t.get("project") != project:
            report(errors, loc, "task identity must match the directory")
        origin = t.get("source_message")
        if origin:
            pair = (origin.get("server", ""), origin.get("sender"), origin.get("message_id"))
            if pair[1] and pair[1].isdigit() and not pair[0]:
                report(errors, loc, "server origin required")
            if pair in origins:
                report(errors, loc, "duplicate message already used by " + origins[pair])
            origins[pair] = loc
        historical = folder.endswith("/000-archive") or t.get("status") in ["completed", "cancelled", "выполнена", "отказ"]
        for role in ["assignee", "reviewer"]:
            user = t.get(role)
            if (role == "reviewer" and user == None) or (role == "assignee" and user == "не назначен"):
                continue
            if historical and user and user not in members and "/" not in user and user not in [".", ".."] and (host("list", "members/" + user) or {}).get("vaibe.yaml") == False:
                continue
            if user not in members:
                report(errors, loc, role + " must be a project member")
        for ref in t.get("depends_on", []) + t.get("related_to", []):
            target, _, ident = ref.rpartition("/")
            links.append((loc, (target or project) + "/" + ident.lstrip("0")))
        results = host("list", loc + "/results") or {}
        for entry, is_dir in results.items():
            if not is_dir or not version(entry):
                report(errors, loc + "/results/" + entry, "expected a vN result directory")
            elif inspect and not host("has-content", loc + "/results/" + entry):
                report(errors, loc, "empty result " + entry)
            elif not inspect and not host("list", loc + "/results/" + entry):
                report(errors, loc, "empty result " + entry)
        review(errors, loc, t, results)
        v = t.get("result_version")
        if v != None and v != "inline" and not results.get(v):
            report(errors, loc, "result directory missing")

def main(command, input):
    errors, seen, links, checked = [], {}, [], {}
    origins = {}
    for project, directory in (host("list", "projects") or {}).items():
        if not directory or project == "_archive":
            continue
        folder = "projects/" + project
        p = card(errors, folder, "Project")
        members = p.get("members", [])
        for user in members:
            if user in checked:
                continue
            if user.strip() != user or user in [".", ".."] or any([c in user for c in '/\\<>:"|?*'.elems()]):
                report(errors, folder, "invalid member name")
                continue
            checked[user] = True
            if card(errors, "members/" + user, "Member").get("username") != user:
                report(errors, folder, "member identity mismatch")
        for suffix in ["/tasks", "/tasks/000-archive"]:
            tasks(errors, project, members, folder + suffix, seen, links, origins, input.get('inspect_results'))
    for loc, ref in links:
        if ref not in seen:
            report(errors, loc, "unknown task reference " + ref)
    return errors

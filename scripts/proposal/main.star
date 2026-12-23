def literal(value, limit):
    if type(value) != "string" or not value.strip() or len(list(value.codepoints())) > limit:
        fail("invalid proposal text")
    for n in value.codepoint_ords():
        if (n < 32 and n not in [9, 10, 13]) or n == 127:
            fail("control character")
    return json.encode(value).replace(chr(96), "\\u0060").replace(chr(8232), "\\u2028").replace(chr(8233), "\\u2029")

# Prefix every source line so GitLab cannot interpret embedded commands or fences.
def block(text):
    if type(text) != "string" or not text.strip():
        fail("missing proposal content")
    return "    " + text.replace("\r\n", "\n").replace("\r", "\n").replace("\n", "\n    ")

def full(task, sender, mid, suggestion):
    if sorted(task.keys()) != ["acceptance_criteria", "expected_outcome", "requirements", "title"]:
        fail("invalid proposal")
    checks = task["acceptance_criteria"]
    if type(checks) != "list" or not checks:
        fail("invalid criteria")
    body = "\n".join([
        "## Получено от отправителя", "",
        "Инстанс " + sender + " · сообщение " + mid, "",
        "### Задача", "", block(task["title"]), "",
        "### Ожидаемый результат", "", block(task["expected_outcome"]), "",
        "### Требования", "", block(task["requirements"]), "",
        "### Критерии приёмки", "",
        "\n".join([block(str(i+1) + ". " + v) for i, v in enumerate(checks)]), "",
        "## Проверка", "", block(suggestion), "",
        "Для уточнения начните отдельный комментарий строкой " + chr(96) + "@vaibe-os уточнить" + chr(96) + ". Текст ниже получит автор заявки.",
        "Карточка ещё не создана.",
    ])
    return {"description": body}

def main(command, input):
    if command == "preflight":
        if input["type"] == "task.proposal.answer":
            return {"text": block(input["payload"]["text"]), "max_characters": 1000000 - 160}
        uid = "00000000-0000-4000-8000-000000000000"
        draft = full(input["payload"], uid, uid, "Выберите проект при принятии задачи.")
        return {"text": draft["description"], "max_characters": 1048576}
    if "task" not in input:
        fail("requires a received proposal")
    task = input["task"]
    if input.get("version") == 2:
        suggestion = "Выберите проект при принятии задачи."
        if command == "recommend":
            suggestion = host("suggest") or suggestion
        return full(task, input["sender"], input["message_id"], suggestion)
    if type(task) != "dict" or sorted(task.keys()) != ["acceptance_criteria", "expected_outcome", "title"]:
        fail("invalid proposal")
    checks = task["acceptance_criteria"]
    if type(checks) != "list" or not (1 <= len(checks) and len(checks) <= 50):
        fail("invalid criteria")
    sender, mid = input["sender"], input["message_id"]
    fence = chr(96) * 3
    criteria = "\n".join([str(i+1) + ". " + literal(v, 2000) for i, v in enumerate(checks)])
    proposal = input.get("suggestion", "Выберите проект вручную. Надёжной рекомендации нет.")
    if command == "recommend":
        proposal = host("suggest") or proposal
    body = "\n".join([
        "## Получено от отправителя", "",
        "Инстанс " + chr(96) + sender + chr(96) + " · сообщение " + chr(96) + mid + chr(96), "",
        fence + "text", "Заголовок", literal(task["title"], 200), "",
        "Ожидаемый результат", literal(task["expected_outcome"], 10000), "",
        "Критерии приёмки", criteria, fence, "",
        "## Предложение серверного агента", "", fence + "text", literal(proposal, 1000), fence, "",
        "Получатель выбирает проект при принятии задачи. Карточка ещё не создана.",
    ])
    return {"description": body}

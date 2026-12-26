import json

with open("progress.json", "r", encoding="utf-8") as file:
    data = json.load(file)

allowed = {"done", "in-progress", "planned"}
seen = set()
count = 0
rows = []

for proj in data["projects"]:
    if proj["status"] not in allowed:
        raise SystemExit(f"Bad status: {proj}")
    if proj["number"] in seen:
        raise SystemExit(f"Duplicate number: {proj['number']}")
    seen.add(proj["number"])
    if proj["status"] == "done":
        count += 1
    rows.append(f"| {proj['number']} | {proj['name']} | {proj['date']} | {proj['status']} | {proj['learned']} |")

print(f"AI PROJECT ROADMAP PROGRESS : {count} / {data['goal']}")

lines = ["# Learning Log", "", f"Progress: {count} / {data['goal']}", "",
         "| # | Project | Date | Status | Learned |",
         "|---|---------|------|--------|---------|"] + rows

with open("LEARNING_LOG.md", "w", encoding="utf-8") as file:
    file.write("\n".join(lines))
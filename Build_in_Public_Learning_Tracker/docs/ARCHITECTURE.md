# Architecture

## How one update flows
1. A project finishes; one entry is added or updated in `progress.json`.
2. `tracker.py` loads the JSON.
3. A single loop validates each status, rejects duplicate numbers, counts done projects and builds table rows.
4. The script prints progress and writes `LEARNING_LOG.md`.
5. Pytest independently checks the data rules.

## Where things come in
- Data: `progress.json`.
- Model: none; this is a tracking tool.
- Tools: Python 3.12, json, pytest, Markdown.

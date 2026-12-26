# Project 4 — Build-in-Public Learning Tracker

## Business Problem
Motivation fades without visible progress, and employers value consistency over claims. A learning journey spread across folders and commits is hard to show in one place.

## Objective
One data file records every roadmap project, and one script validates it, counts progress and generates a readable learning log — so updating progress is a one-line data change, never hand-edited tables.

## How It Works
- `progress.json` — goal, start date and one entry per project (number, name, date, status, learned).
- `tracker.py` — single loop that validates status (done / in-progress / planned), rejects duplicate numbers, counts done projects, prints progress and writes `LEARNING_LOG.md`.
- `LEARNING_LOG.md` — generated Markdown table, never edited by hand.
- `tests/test_tracker.py` — pytest checks for allowed statuses, unique numbers and goal.

## Setup (Windows PowerShell)
```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python tracker.py
python -m pytest tests -q
```

## Verification
- Positive: progress prints and `LEARNING_LOG.md` regenerates with every entry.
- Negative: an invalid status (`finished`) is rejected with a clear `Bad status` message.
- Tests: 3 passed.

## Progress
- [x] Data file with real entries
- [x] Tracker script with validation
- [x] Generated learning log
- [x] Negative test
- [x] Pytest suite green
- [x] README and 8 documentation files
- [x] Commit and push

# Results

## Before
- Python 3.14.2 via the `py` launcher and 3.14.4 via `python`, with no pinned project environment.
- No way to prove two machines had the same setup.

## After (verified 25 Dec 2026)
- `aienv` created from Python 3.12.6 and selected as the VS Code interpreter.
- Starter packages installed and pinned in `requirements.txt`.
- Smoke test output:

```text
Python Version : 3.12.6
numpy version : 2.5.5
matplotlib version : 3.11.2
pandas version : 3.1.2
sklearn version : 1.10.0
jupyter_core version : 5.9.1
Negative test: missing-module message with fix command, no traceback.
Project committed and pushed to GitHub.

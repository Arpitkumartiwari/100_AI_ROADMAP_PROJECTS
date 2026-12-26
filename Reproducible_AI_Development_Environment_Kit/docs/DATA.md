# Data

## Where the data comes from
This project has no dataset. Its "data" is the environment definition: Python 3.12.6 and the exact package versions recorded in `requirements.txt` (numpy 2.5.5, pandas 3.1.2, matplotlib 3.11.2, scikit-learn 1.10.0, jupyter 1.1.1).

## How often it changes
Only when a package is deliberately upgraded. The upgrade is done inside `aienv`, then `requirements.txt` is regenerated with `python -m pip freeze > requirements.txt` and committed.

## Keeping stale information out
`setup_check.py` prints the versions actually installed, so a stale environment cannot silently pass as current. The virtual environment itself is never committed; `requirements.txt` is the single source of truth.

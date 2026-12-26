# Evals

## Test 1: Positive run
- Run `python tracker.py`.
- Pass: progress prints and `LEARNING_LOG.md` contains one row per entry.

## Test 2: Negative status
- Set a status to `finished` and run again.
- Pass: script stops with a clear `Bad status` message and writes nothing new.

## Test 3: Pytest suite
- Run `python -m pytest tests -q`.
- Pass: 3 passed (allowed statuses, unique numbers, goal is 100).

# Evals

## Test 1: Smoke test (positive)
- Run: `python .\setup_check.py`
- Expected: Python 3.12.6, numpy 2.5.5, matplotlib 3.11.2, pandas 3.1.2, sklearn 1.10.0, jupyter_core 5.9.1.
- Pass: every version prints and the script exits normally.

## Test 2: Missing package (negative)
- Setup: temporarily add `import fake_package` inside the `try` block.
- Run: `python .\setup_check.py`
- Expected: `Missing Module : fake_package` followed by `Run: python -m pip install -r requirements.txt`.
- Pass: clear message, no traceback, non-zero exit. The fake import is removed after the test.

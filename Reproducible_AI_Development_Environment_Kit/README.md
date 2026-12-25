# Project 1: Reproducible AI Development Environment Kit

Phase 0 - Developer Environment Setup | Beginner | 2-3 hours

## Business Problem
Teams lose days to "works on my machine" bugs because Python versions, packages and editor settings differ between developers.

## Objective
Build a reproducible environment so any developer can clone, follow README, create same environment, and verify with one smoke-test command.

## Tech Stack
- Python 3.12
- VS Code
- Git and GitHub
- venv (aienv)
- pip
- NumPy, Pandas, Matplotlib, scikit-learn, Jupyter

## Setup (Windows PowerShell)

```powershell
py -3.12 -m venv aienv
.\aienv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

## Verification

```powershell
python .\setup_check.py
```

Verified output on 25 Dec 2026:

```text
Python Version : 3.12.6
numpy version : 2.5.5
matplotlib version : 3.11.2
pandas version : 3.1.2
sklearn version : 1.10.0
jupyter_core version : 5.9.1
```

## Negative Test

A fake package import was added temporarily to verify error handling. The script reported the missing module and the fix command instead of a traceback:

```text
Missing Module : fake_package
Run: python -m pip install -r requirements.txt
```

The fake import was removed after the test and the final clean run passed.

## Key Decisions

- Python 3.12 is pinned via the `py -3.12` launcher because the roadmap specifies Python 3.11/3.12, even though Python 3.14 is also installed on this machine.
- The virtual environment is named `aienv` and is never committed to Git; `requirements.txt` is the source of truth for packages.
- This project lives inside the `100_AI_ROADMAP_PROJECTS` monorepo, one folder per roadmap project.

## Progress
- [x] Project folder structure created
- [x] Project README created
- [x] Virtual environment created and activated
- [x] Starter packages installed
- [x] Package versions pinned
- [x] setup_check.py completed
- [x] Smoke test passed
- [x] Negative test passed
- [x] Changes committed and pushed
# Architecture

## How one verification request flows
1. The developer activates the `aienv` virtual environment.
2. The developer runs `python .\setup_check.py`.
3. The script imports NumPy, pandas, Matplotlib, scikit-learn and Jupyter core inside a `try` block.
4. On success it prints the Python version and every package version, then a pass line.
5. On a missing package it prints which module is missing and the exact install command, then exits with code 1.

## Where things come in
- Data: package versions pinned in `requirements.txt`.
- Model: none in this project; this is the environment layer every later model project will run on.
- Tools: Python 3.12, venv, pip, VS Code, Git.

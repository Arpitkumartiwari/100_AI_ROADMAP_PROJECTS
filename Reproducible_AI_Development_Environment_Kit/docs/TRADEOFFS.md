# Tradeoffs

## Decision 1: Pin Python 3.12, not the newest 3.14
- The machine also has Python 3.14 installed. This project targets Python 3.11/3.12, and AI libraries are most stable on 3.12.
- Tradeoff: giving up the newest Python features in exchange for package compatibility and a reproducible setup.

## Decision 2: venv named `aienv`, not committed to Git
- The environment folder is large and machine-specific, so it is gitignored.
- Tradeoff: every developer runs one setup command, in exchange for a small repo where `requirements.txt` is the single source of truth.

## Decision 3: Project folder inside a shared repository
- Tradeoff: the project shares a repo with other work, in exchange for one place where environment conventions stay consistent.

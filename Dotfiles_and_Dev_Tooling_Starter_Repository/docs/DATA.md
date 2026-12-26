# Data

## Where the data comes from
The configs are exported from the real machine, not invented: VS Code settings copied from the user settings file, and the extensions list generated with `code --list-extensions`.

## How often it changes
Whenever the developer changes their editor setup. The export commands are re-run and the updated files are committed, so the repo stays the source of truth.

## Keeping stale information out
Git name and email stay as placeholders (`YOUR_NAME`, `YOUR_EMAIL@example.com`) in the template, so personal details are never committed. Backup files (`*.bak-*`) and temp test folders are gitignored.

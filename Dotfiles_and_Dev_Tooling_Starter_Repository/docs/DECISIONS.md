# Decisions

- VS Code settings and extensions are exported from the real machine, not invented.
- Git name and email stay as placeholders in the template; personal details are never committed.
- install.ps1 backs up every existing destination file with a timestamp before overwriting.
- Dry-run mode previews all changes without touching anything.
- A real install is not run on the source machine, to avoid overwriting the real .gitconfig with placeholders.
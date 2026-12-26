# Evals

## Test 1: Dry-run (positive)
- Run: `.\install.ps1 -DryRun`
- Expected: three planned copies printed (VS Code settings, PowerShell profile, Git template) plus the full extensions list, with nothing changed on disk.
- Pass: every source and destination is correct and no file is modified.

## Test 2: Git template parse (positive)
- Run: `git config --file git\.gitconfig.template --list`
- Expected: all template settings listed with no error.
- Pass: Git can read the template without applying it.

## Test 3: Safe copy (edge)
- Setup: create `tests\temp\profile.ps1` with old content, then copy the real profile over it.
- Expected: the temp file contains the new profile; real configs are untouched.
- Pass: copy logic verified without risking the source machine.

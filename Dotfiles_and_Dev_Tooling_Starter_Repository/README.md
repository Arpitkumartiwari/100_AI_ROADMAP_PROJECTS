# Project 2: Dotfiles and Dev-Tooling Starter Repository

Phase 0 - Developer Environment Setup | Beginner | 3-4 hours

## Business Problem
A new laptop or cloud VM should become productive in minutes, not after a day of manual configuration. Without version-controlled dotfiles, every machine ends up slightly different and setup knowledge lives only in one person's memory.

## Objective
Build a starter repository containing VS Code settings, a PowerShell profile with aliases, a Git config template, and an install script with a dry-run mode that backs up existing files before copying anything.

## Tech Stack
- Git and GitHub
- VS Code settings JSON
- PowerShell
- Markdown

## Project Structure

```text
Dotfiles_and_Dev_Tooling_Starter_Repository/
|-- docs/
|   `-- DECISIONS.md
|-- git/
|   `-- .gitconfig.template
|-- powershell/
|   `-- profile.ps1
|-- tests/
|-- vscode/
|   |-- extensions.txt
|   `-- settings.json
|-- .gitignore
|-- install.ps1
`-- README.md
```

## Usage

Preview what the install script will do, without changing anything:

```powershell
.\install.ps1 -DryRun
```

Install for real (existing files are backed up with a timestamp first):

```powershell
.\install.ps1
```

Before a real install, edit `git\.gitconfig.template` and replace `YOUR_NAME` and `YOUR_EMAIL@example.com` with your own details.

## Verification

Dry-run test passed on 25 Dec 2026. The script printed the planned copies without changing anything:

```text
[DryRun] Copy vscode\settings.json -> C:\Users\ACER\AppData\Roaming\Code\User\settings.json
[DryRun] Copy powershell\profile.ps1 -> C:\Users\ACER\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1
[DryRun] Copy git\.gitconfig.template -> C:\Users\ACER\.gitconfig
[DryRun] Install extension aaron-bond.better-comments
... (full extensions list from vscode\extensions.txt)
```

The Git config template was also parse-tested without applying it:

```powershell
git config --file git\.gitconfig.template --list
```

A safe copy test in a temp folder confirmed files copy correctly without touching real configs. A real install was intentionally not run on the source machine, because it would overwrite the real `.gitconfig` with the placeholder template.

## Key Decisions

- VS Code settings and extensions were exported from the real machine instead of invented, so a new machine matches the current one.
- Git name and email are placeholders in the template, so personal details are never committed.
- The install script always backs up an existing destination file with a timestamp before overwriting it.
- Dry-run mode is the default way to preview; nothing changes until the script is run without `-DryRun`.

## Progress
- [x] Project folder structure created
- [x] Project README created
- [x] VS Code settings and extensions list added
- [x] PowerShell profile with aliases added and tested
- [x] Git config template added and parse-tested
- [x] Install script with dry-run mode written
- [x] Dry-run test passed
- [x] Safe copy test passed in temp folder
- [x] Changes committed and pushed
# Architecture

## How one install request flows
1. The developer runs `.\install.ps1 -DryRun` to preview, or `.\install.ps1` to install.
2. `install.ps1` defines `Copy-WithBackup`, which takes a source and a destination.
3. In dry-run mode it only prints the planned copy and returns.
4. In real mode it first copies any existing destination to a timestamped backup, then copies the new file over it.
5. It repeats this for VS Code settings, the PowerShell profile and the Git config template, then installs every extension listed in `vscode\extensions.txt`.

## Where things come in
- Data: the exported VS Code settings, the extensions list, the PowerShell profile and the Git template stored in this repo.
- Model: none in this project; this is the developer-tooling layer.
- Tools: PowerShell, VS Code CLI, Git.

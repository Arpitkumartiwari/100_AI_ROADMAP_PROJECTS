# STEP 1: param([switch]$DryRun)
# STEP 2: $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
# STEP 3: function Copy-WithBackup {
#             param([string]$Source, [string]$Destination)
#             if ($DryRun) { Write-Host "[DryRun] Copy $Source -> $Destination"; return }
#             if (Test-Path $Destination) { Copy-Item $Destination "$Destination.bak-$timestamp" }
#             Copy-Item $Source $Destination -Force
#         }
# STEP 4: Copy-WithBackup "vscode\settings.json" "$env:APPDATA\Code\User\settings.json"
#         Copy-WithBackup "powershell\profile.ps1" $PROFILE
#         Copy-WithBackup "git\.gitconfig.template" "$HOME\.gitconfig"
# STEP 5: Get-Content "vscode\extensions.txt" | ForEach-Object {
#             if ($DryRun) { Write-Host "[DryRun] Install extension $_" }
#             else { code --install-extension $_ }
#         }



param([switch]$DryRun)
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
function Copy-WithBackup {
            param([string]$Source, [string]$Destination)
            if ($DryRun) { Write-Host "[DryRun] Copy $Source -> $Destination"; return }
            if (Test-Path $Destination) { Copy-Item $Destination "$Destination.bak-$timestamp" }
            Copy-Item $Source $Destination -Force
        }

Copy-WithBackup "vscode\settings.json" "$env:APPDATA\Code\User\settings.json"
Copy-WithBackup "powershell\profile.ps1" $PROFILE
Copy-WithBackup "git\.gitconfig.template" "$HOME\.gitconfig"

Get-Content "vscode\extensions.txt" | ForEach-Object {
            if ($DryRun) { Write-Host "[DryRun] Install extension $_" }
            else { code --install-extension $_ }
        }
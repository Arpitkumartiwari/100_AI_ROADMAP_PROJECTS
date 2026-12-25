# PowerShell profile - Dotfiles Starter

Set-Alias ll Get-ChildItem

function gs { git status }
function ga { git add . }
function gcmsg {
    param([string]$Message)
    git commit -m $Message
}
function gp { git push }
function gl { git log --oneline -10 }

function .. { Set-Location .. }
function ... { Set-Location ..\.. }
# Retrieval

This project has no retrieval or RAG component yet. The equivalent check here is: can the install script find every source file and map it to the right destination?

## Example
Question: "Where will the PowerShell profile go?"
How the script answers it: the dry-run prints `Copy powershell\profile.ps1 -> C:\Users\ACER\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`, proving the source was found and the destination resolved from `$PROFILE` before anything is changed.

Retrieval documentation will become a full section in later RAG projects.

# Move one raw file from inbox\ into its data folder. Never overwrites.
# Usage: powershell -ExecutionPolicy Bypass -File .claude\tools\move.ps1 <src> <dest_dir> <new_name>
param([string]$Src, [string]$Dir, [string]$Name)
if (-not (Test-Path $Src)) { Write-Output "no such file: $Src"; exit 1 }
New-Item -ItemType Directory -Force -Path $Dir | Out-Null
$dst = Join-Path $Dir $Name
if (Test-Path $dst) { Write-Output "refused: $dst already exists"; exit 1 }
Move-Item -Path $Src -Destination $dst
Write-Output "moved $Src -> $dst"

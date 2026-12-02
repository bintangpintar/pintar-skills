# Print the next free versioned output path.
# Usage: powershell -ExecutionPolicy Bypass -File .claude\tools\outpath.ps1 <dir> <workflow> <entity> <YYYY-MM> <ext>
param([string]$Dir, [string]$Workflow, [string]$Entity, [string]$Month, [string]$Ext)
New-Item -ItemType Directory -Force -Path $Dir | Out-Null
$v = 1
while (Test-Path (Join-Path $Dir ("{0}_{1}_{2}_v{3:D2}.{4}" -f $Workflow, $Entity, $Month, $v, $Ext))) { $v++ }
Write-Output (Join-Path $Dir ("{0}_{1}_{2}_v{3:D2}.{4}" -f $Workflow, $Entity, $Month, $v, $Ext))

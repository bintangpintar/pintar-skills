# Show column names, row count and up to 5 rows of a CSV, with long numbers and emails masked.
# Usage: powershell -ExecutionPolicy Bypass -File .claude\tools\peek.ps1 <file.csv>
param([string]$File)
if (-not (Test-Path $File)) { Write-Output "no such file: $File"; exit 1 }
$lines = @(Get-Content -Path $File -Encoding UTF8)
Write-Output ("columns: " + $lines[0])
Write-Output ("rows: " + ($lines.Count - 1))
$last = [Math]::Min(5, $lines.Count - 1)
if ($last -ge 1) {
  foreach ($line in $lines[1..$last]) {
    $m = [regex]::Replace($line, '[\w.+-]+@[\w-]+\.[\w.]+', '***@***')
    $m = [regex]::Replace($m, '(\d{6,})(\d{4})', { param($x) ('*' * $x.Groups[1].Value.Length) + $x.Groups[2].Value })
    Write-Output $m
  }
}

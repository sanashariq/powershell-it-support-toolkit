
# PowerShell IT Support Toolkit
# Script: Running Processes
# Purpose: Display processes currently running on Windows.

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "         RUNNING PROCESSES" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Retrieve running processes
$processes = Get-Process

# Display the 10 processes using the most memory
Write-Host ""
Write-Host "TOP 10 PROCESSES BY MEMORY USAGE" -ForegroundColor Yellow
Write-Host ""

$processes |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 10 `
        ProcessName,
        Id,
        @{Name="Memory(MB)"; Expression={[math]::Round($_.WorkingSet64 / 1MB, 2)}},
        CPU |
    Format-Table -AutoSize

Write-Host ""
Write-Host "Total Running Processes: $($processes.Count)"

Write-Host ""
Write-Host "Process check complete." -ForegroundColor Green


# PowerShell IT Support Toolkit
# Script: Disk Space Checker
# Purpose: Check available storage on computer drives.

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "         DISK SPACE CHECKER" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Retrieve fixed disk drives
$drives = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType = 3"

if (-not $drives) {
    Write-Host "No fixed drives were found." -ForegroundColor Yellow
    exit
}

foreach ($drive in $drives) {

    # Convert bytes into gigabytes
    $totalGB = [math]::Round($drive.Size / 1GB, 2)
    $freeGB = [math]::Round($drive.FreeSpace / 1GB, 2)
    $usedGB = [math]::Round(($drive.Size - $drive.FreeSpace) / 1GB, 2)

    # Calculate percentage of available space
    $freePercent = [math]::Round(($drive.FreeSpace / $drive.Size) * 100, 2)

    Write-Host ""
    Write-Host "Drive: $($drive.DeviceID)" -ForegroundColor Cyan
    Write-Host "Total Storage: $totalGB GB"
    Write-Host "Used Storage:  $usedGB GB"
    Write-Host "Free Storage:  $freeGB GB"
    Write-Host "Free Space:    $freePercent%"

    if ($freePercent -lt 15) {
        Write-Host "WARNING: Low disk space!" -ForegroundColor Red
    }
    else {
        Write-Host "Status: Healthy storage space" -ForegroundColor Green
    }

    Write-Host "------------------------------------"
}

Write-Host ""
Write-Host "Disk space check complete." -ForegroundColor Green

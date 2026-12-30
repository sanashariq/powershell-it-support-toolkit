
# PowerShell IT Support Toolkit
# Script: Toolkit Menu
# Purpose: Provide a menu to launch IT support tools.

# Get the folder containing this script
$scriptFolder = $PSScriptRoot

do {
    Clear-Host

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "       POWERSHELL IT SUPPORT TOOLKIT" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    Write-Host ""
    Write-Host "1. System Information"
    Write-Host "2. Disk Space Checker"
    Write-Host "3. Network Information"
    Write-Host "4. Running Processes"
    Write-Host "5. Exit"

    Write-Host ""
    $choice = Read-Host "Enter your choice"

    switch ($choice) {

        "1" {
            & "$scriptFolder\system-info.ps1"
        }

        "2" {
            & "$scriptFolder\disk-space-check.ps1"
        }

        "3" {
            & "$scriptFolder\network-info.ps1"
        }

        "4" {
            & "$scriptFolder\running-processes.ps1"
        }

        "5" {
            Write-Host "Exiting toolkit. Goodbye!" -ForegroundColor Green
        }

        default {
            Write-Host "Invalid choice. Please enter 1-5." -ForegroundColor Red
        }
    }

    if ($choice -ne "5") {
        Write-Host ""
        Read-Host "Press Enter to return to the menu"
    }

} while ($choice -ne "5")


# PowerShell IT Support Toolkit
# Script: System Information
# Purpose: Collect basic Windows system information.

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       SYSTEM INFORMATION" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Retrieve operating system information
$os = Get-CimInstance -ClassName Win32_OperatingSystem

# Retrieve computer hardware information
$computer = Get-CimInstance -ClassName Win32_ComputerSystem

# Calculate installed RAM in gigabytes
$ramGB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)

# Calculate system uptime
$uptime = (Get-Date) - $os.LastBootUpTime

# Display system information
Write-Host ""
Write-Host "Computer Name:       $($computer.Name)"
Write-Host "Manufacturer:        $($computer.Manufacturer)"
Write-Host "Computer Model:      $($computer.Model)"
Write-Host "Windows Edition:     $($os.Caption)"
Write-Host "Windows Version:     $($os.Version)"
Write-Host "System Architecture: $($os.OSArchitecture)"
Write-Host "Installed RAM:       $ramGB GB"
Write-Host "Last Boot Time:      $($os.LastBootUpTime)"
Write-Host "System Uptime:       $($uptime.Days) days, $($uptime.Hours) hours, $($uptime.Minutes) minutes"

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       INFORMATION COMPLETE" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan

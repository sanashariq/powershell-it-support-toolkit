
# PowerShell IT Support Toolkit
# Script: Network Information
# Purpose: Display basic network configuration.

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "        NETWORK INFORMATION" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Display computer hostname
Write-Host ""
Write-Host "Computer Name: $env:COMPUTERNAME"

# Retrieve network adapters
$adapters = Get-NetAdapter

foreach ($adapter in $adapters) {

    Write-Host ""
    Write-Host "Network Adapter: $($adapter.Name)" -ForegroundColor Cyan
    Write-Host "Description: $($adapter.InterfaceDescription)"
    Write-Host "Status: $($adapter.Status)"
    Write-Host "MAC Address: $($adapter.MacAddress)"

    # Retrieve IP configuration for this adapter
    $config = Get-NetIPConfiguration -InterfaceIndex $adapter.InterfaceIndex -ErrorAction SilentlyContinue

    if ($config) {
        Write-Host "IPv4 Address: $($config.IPv4Address.IPAddress)"
        Write-Host "Default Gateway: $($config.IPv4DefaultGateway.NextHop)"
        Write-Host "DNS Servers: $($config.DNSServer.ServerAddresses -join ', ')"
    }
    else {
        Write-Host "No IP configuration available."
    }

    Write-Host "------------------------------------"
}

Write-Host ""
Write-Host "Network information check complete." -ForegroundColor Green

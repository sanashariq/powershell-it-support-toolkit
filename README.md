\# PowerShell IT Support Toolkit



\## Project Overview


## Project Preview

![PowerShell Toolkit Menu](screenshots/toolkit-menu.png)


The PowerShell IT Support Toolkit is a Windows administration project designed to automate common IT support and troubleshooting tasks.



The toolkit uses PowerShell to collect system information, monitor disk space, display network configuration, and inspect running processes. An interactive menu allows users to launch each tool from one central location.



\## Features



\### 1. System Information

\- Retrieves computer name, manufacturer, and model.

\- Displays Windows edition and version.

\- Reports system architecture and installed RAM.

\- Calculates system uptime.



\### 2. Disk Space Checker

\- Identifies fixed disk drives.

\- Displays total, used, and available storage.

\- Calculates available storage percentage.

\- Warns when free disk space falls below 15%.



\### 3. Network Information

\- Displays computer hostname.

\- Identifies network adapters and their status.

\- Retrieves IPv4 addresses and default gateways.

\- Displays DNS server information and MAC addresses.



\### 4. Running Processes

\- Retrieves currently running processes.

\- Displays process IDs.

\- Shows memory usage.

\- Identifies the top 10 processes by memory consumption.



\### 5. Interactive Toolkit Menu

\- Provides a central menu for launching each script.

\- Allows users to navigate between tools.

\- Includes an exit option.



\## Technologies Used



\- Windows 11

\- Windows PowerShell 5.1

\- Windows Management Instrumentation (CIM)

\- PowerShell cmdlets



\## Project Structure

powershell-it-support-toolkit/
│
├── scripts/
│   ├── system-info.ps1
│   ├── disk-space-check.ps1
│   ├── network-info.ps1
│   ├── running-processes.ps1
│   └── toolkit-menu.ps1
│
├── screenshots/
│   └── toolkit-menu.png
│
└── README.md



\## How to Run



1\. Download or clone this repository.

2\. Open Windows PowerShell.

3\. Navigate to the project folder.

4\. If necessary, temporarily allow script execution in the current PowerShell session:



```powershell

Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

```



5\. Launch the interactive menu:



```powershell

.\\scripts\\toolkit-menu.ps1

```



6\. Select a tool from the menu.



\## Learning Objectives


Through this project, I practiced:

- Using PowerShell cmdlets to retrieve Windows system information.
- Querying Windows system data with CIM.
- Monitoring disk space and identifying low-storage conditions.
- Retrieving network adapter and IP configuration details.
- Listing and analyzing running processes.
- Using loops, conditional statements, and switch statements.
- Automating common IT support and system administration tasks.
- Organizing and documenting scripts for a GitHub portfolio.



\## Project Status


**Version 1.0 — Core functionality completed**

All five scripts have been implemented and tested on Windows 11 using PowerShell 5.1.

Planned improvements:
- Add error handling and input validation.
- Implement diagnostic logging.
- Improve reporting and user feedback.


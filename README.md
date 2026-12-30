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



```text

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

└── README.md

```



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



This project provided hands-on experience with:



\- PowerShell scripting and automation.

\- Variables, loops, conditional statements, and functions/cmdlets.

\- Windows system administration.

\- Disk and process management.

\- Network configuration and troubleshooting.

\- Organizing and documenting a technical project.



\## Project Status



Completed initial version. Future improvements may include additional troubleshooting tools, error handling, logging, and enhanced reporting.


# IT Diagnostic Toolkit

## Project C — Stage 1
### Hardware Inventory Report Generator

## Overview
A PowerShell-based tool that collects hardware
information from a Windows computer.

## Features
- CPU information collection
- Physical RAM inventory
- Storage device inventory
- Automatic TXT report generation

## Technologies
- PowerShell
- CIM/WMI
- Windows Storage PowerShell module

## Execution

Run the script using:

.\hardware_inventory.ps1

The report is generated in the same directory.

## Privacy
The generated hardware report is excluded
from version control because it contains
machine-specific information.

## Future Development
- Windows system diagnostics
- Network diagnostics
- Automated troubleshooting
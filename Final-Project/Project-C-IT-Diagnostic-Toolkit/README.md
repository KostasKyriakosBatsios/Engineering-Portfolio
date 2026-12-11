# IT Diagnostic Toolkit

## Project C — IT Diagnostic Toolkit

A progressive project to build a small set of tools and repeatable procedures for collecting system information and supporting first-line troubleshooting.

## Completed stage

### Stage 1 — Hardware Inventory Report Generator

A PowerShell-based tool that collects hardware information from a Windows computer.

**Features**
- CPU information collection
- Physical RAM inventory
- Storage device inventory
- Automatic TXT report generation

**Technologies**
- PowerShell
- CIM/WMI
- Windows Storage PowerShell module

**Execution**

Run the script using:

```powershell
.\hardware_inventory.ps1
```

The report is generated in the same directory.

## Related learning and practical exercises
- [Week 01 — PC Hardware Inspection Methodology](../../03-Computer-Architecture/Week-01/friday-pc-hardware-inspection.md)
- [Week 02 — Windows Performance Investigation](../../07-Windows-Administration/Week-02/friday-windows-performance-investigation.md)

These are learning exercises that build the diagnostic knowledge around the toolkit. They are not yet integrated as features in the PowerShell script.

## Privacy
The generated hardware report is excluded from version control because it contains machine-specific information. Do not commit reports containing hostnames, serial numbers, asset identifiers, or other private system details.

## Future development
- Windows performance and process diagnostics
- Network diagnostics
- Structured troubleshooting checks
- Safer output handling and configurable report formats

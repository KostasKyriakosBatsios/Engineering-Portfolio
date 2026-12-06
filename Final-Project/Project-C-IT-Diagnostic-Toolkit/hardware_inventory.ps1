$cpu = Get-CimInstance -ClassName Win32_Processor | 
        Select-Object Name, Manufacturer, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed

$ram = Get-CimInstance -ClassName Win32_PhysicalMemory |
        Select-Object DeviceLocator, Capacity, Speed, ConfiguredClockSpeed

$disk = Get-PhysicalDisk | 
        Select-Object FriendlyName, MediaType, BusType, HealthStatus, OperationalStatus, Size

$reportPath = Join-Path -Path $PSScriptRoot -ChildPath "hardware_inventory_report.txt"

"=== Hardware Inventory Report ===" |
    Set-Content -Path $reportPath -Encoding UTF8

"Generated: $(Get-Date)" |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

"`n=== CPU ===" |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

$cpu | Format-List |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

"`n=== RAM ===" |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

$ram | Format-Table |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

"`n=== Storage ===" |
    Out-File -FilePath $reportPath -Append -Encoding UTF8

$disk | Format-Table | 
    Out-File -FilePath $reportPath -Append -Encoding UTF8
# Week 01 — PC Hardware Fundamentals

**Status:** Not started  
**Session:** Friday — 1 hour  
**Goal:** Identify the main components of a personal computer, explain their roles, and use Windows tools to inspect the hardware without opening the computer.

## 1. Learning objectives

By the end of this session, I should be able to:
- Explain the purpose of the CPU, RAM, motherboard, storage, GPU, and PSU.
- Distinguish between memory (RAM) and storage (SSD/HDD).
- Identify the main hardware components installed in my PC.
- Find basic hardware information using built-in Windows tools.
- Connect common hardware symptoms with possible causes.

## 2. Main PC components

| Component | Main purpose | What to check |
|---|---|---|
| CPU (Central Processing Unit) | Executes instructions and performs general-purpose calculations | Model, cores, threads, clock speed, temperature (when available) |
| RAM (Random Access Memory) | Temporarily holds data and programs currently in use | Total capacity, speed, number of installed modules |
| Motherboard | Connects components and allows them to communicate | Model, chipset, supported CPU/RAM, expansion slots |
| Storage (SSD/HDD) | Stores the operating system, applications, and files persistently | Type, capacity, available space, health indicators |
| GPU (Graphics Processing Unit) | Processes graphics and parallel workloads | Model, dedicated/shared memory, driver |
| PSU (Power Supply Unit) | Converts AC power from the wall into regulated DC power for PC components | Rated wattage, connectors, reliability; do not open the PSU |

## 3. Important distinctions

### RAM vs. storage
- RAM is temporary working memory. Its contents are lost when the computer is powered off.
- An SSD or HDD stores data persistently, including files and the operating system.
- More RAM can help when many applications are open, while faster storage can improve boot and loading times.

### CPU vs. GPU
- The CPU handles a wide range of general computing tasks.
- The GPU specializes in graphics processing and highly parallel workloads.
- Some systems use integrated graphics built into or alongside the CPU; others have a separate graphics card.

### Motherboard and PSU
- The motherboard provides the physical and electrical connections between components.
- The PSU supplies power to the system. Its rated wattage alone does not guarantee quality or compatibility.

## 4. Practical exercise — inspect my PC

Use the following Windows tools. Do not open the PC case for this exercise.

1. **Task Manager:** Press Ctrl + Shift + Esc → Performance. Inspect CPU, Memory, Disk, and GPU.
2. **System Information:** Press Win + R, enter msinfo32, and inspect System Summary and BaseBoard information.
3. **Device Manager:** Right-click Start → Device Manager. Inspect Processors, Display adapters, and Disk drives.
4. **Disk Management:** Press Win + R, enter diskmgmt.msc, and inspect the installed drives and partitions. Do not change or format anything.
5. **Optional PowerShell:** Open PowerShell and run:

```powershell
Get-CimInstance Win32_Processor |
  Select-Object Name, NumberOfCores, NumberOfLogicalProcessors

Get-CimInstance Win32_PhysicalMemory |
  Select-Object Manufacturer, Capacity, Speed

Get-CimInstance Win32_DiskDrive |
  Select-Object Model, MediaType, Size

Get-CimInstance Win32_VideoController |
  Select-Object Name, AdapterRAM, DriverVersion

Get-CimInstance Win32_BaseBoard |
  Select-Object Manufacturer, Product
```

**Note:** Some systems do not report every field accurately through Windows or PowerShell. Record unavailable information as “Not reported” rather than guessing.

## 5. Hardware inventory

Complete this table with information from my own PC.

| Component | My PC |
|---|---|
| CPU model | To be completed |
| CPU cores / logical processors | To be completed |
| Installed RAM | To be completed |
| RAM speed (if reported) | To be completed |
| Motherboard manufacturer / model | To be completed |
| Storage drives (type and capacity) | To be completed |
| GPU model | To be completed |
| Windows version | To be completed |

## 6. Basic troubleshooting connections

| Symptom | Possible areas to investigate |
|---|---|
| PC does not power on | Power cable, wall outlet, PSU, motherboard, power button |
| PC powers on but no display | Monitor/input cable, GPU, RAM, display output |
| PC feels slow with many apps open | RAM usage, CPU usage, background processes, storage activity |
| Slow boot or file loading | Storage type, available space, drive health, startup applications |
| Unexpected shutdowns | Overheating, power delivery, hardware or driver problems |

These are starting points, not definitive diagnoses. Check symptoms and evidence before replacing components.

## 7. Tasks and reflection

- [ ] Identify all six main components and explain their purpose in my own words.
- [ ] Explain the difference between RAM and storage.
- [ ] Inspect my PC using Task Manager and System Information.
- [ ] Complete the hardware inventory table.
- [ ] Identify one component or specification I could not find.
- [ ] Write down one hardware symptom and describe how I would investigate it.

### Reflection
- Which component was easiest to identify?
- Which specification was unfamiliar?
- What did I learn about the hardware in my own PC?

## References
- [Microsoft — Open System Information](https://support.microsoft.com/windows/open-system-information)
- [Microsoft Learn — Get-CimInstance](https://learn.microsoft.com/powershell/module/cimcmdlets/get-ciminstance)
- [Microsoft Learn — Device Manager](https://support.microsoft.com/windows/open-device-manager)

**Safety:** Do not open the PSU. Do not work on internal components while the PC is connected to power. No disassembly is required for this session.

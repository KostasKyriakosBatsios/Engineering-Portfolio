# Tuesday - Computer Hardware Fundamentals

**Week:** 01  
**Date:** 2026-12-01  
**Status:** Completed    
**Goal:** Identify the main components of a computer, explain their roles, and understand how they exchange data and receive electrical power.

## 1. Overview

A computer is a system of interconnected hardware components. Each component has a specific role:

- The **CPU** executes program instructions.
- **RAM** holds data and instructions that are currently in use.
- **Storage** (SSD/HDD) keeps files and programs when the computer is powered off.
- The **GPU** processes graphics and can accelerate parallel workloads.
- The **motherboard** provides the physical and electrical connections that allow components to communicate.
- The **PSU** supplies electrical power.
- **I/O devices** allow the computer to receive input and provide output.
- **BIOS/UEFI firmware** initializes the hardware and starts the boot process.

## 2. Central Processing Unit (CPU)

The CPU (Central Processing Unit) executes instructions and performs arithmetic, logical, and control operations.

Key terms:

- **Core:** An execution unit within the processor. A CPU with multiple cores can execute multiple instruction streams concurrently.
- **Clock speed:** The rate at which a processor's clock cycles occur, commonly expressed in GHz. Clock speed alone does not determine performance.
- **Cache:** Small, very fast memory close to or inside the CPU. It keeps frequently used data and instructions readily available.
- **Registers:** Very small, extremely fast storage locations used directly by the CPU during instruction execution.

More CPU cores do not replace RAM. Cores provide processing capacity; RAM provides working space for active programs and data.

## 3. Motherboard

The motherboard is the main printed circuit board (PCB) of a computer. It connects components and provides pathways for power, data, and control signals.

Common motherboard features include:

- **CPU socket:** Holds the processor and provides its electrical connection.
- **DIMM slots:** Hold RAM modules.
- **PCI Express (PCIe) slots:** Connect graphics cards and other expansion cards.
- **M.2 connectors:** Commonly connect NVMe SSDs.
- **SATA connectors:** Connect SATA storage devices.
- **Chipset:** Provides platform connectivity for a range of peripheral devices and interfaces.
- **Power connectors and voltage regulator modules (VRMs):** Deliver and regulate power for components such as the CPU.

A motherboard is more than a mounting board: its electrical traces and interfaces enable components to exchange signals and data.

## 4. Random Access Memory (RAM)

RAM is the computer's main working memory. Programs and data needed by the operating system and applications are loaded into RAM so the CPU can access them efficiently.

Important characteristics:

- RAM is **volatile**: its contents are normally lost when power is removed.
- Capacity is commonly measured in gigabytes (GB).
- More RAM can help when many applications, virtual machines, containers, or large datasets are used simultaneously.
- RAM capacity and CPU core count describe different resources. More cores do not compensate for insufficient RAM.

### Memory hierarchy

A simplified hierarchy, from the CPU's closest working storage to long-term storage:

1. CPU registers
2. CPU cache (L1, L2, and L3)
3. Main memory (RAM)
4. SSD/HDD storage

In general, the levels closer to the CPU are faster, smaller, and more expensive per byte.

### Virtual memory and paging

Operating systems provide each process with a virtual address space. They manage mappings between virtual memory and physical RAM.

When memory demand is high, the operating system may move less-active memory pages between RAM and storage. On Windows, the page file can support this process. Storage is much slower than RAM, so heavy paging can cause significant performance degradation. A page file is not a replacement for adequate physical RAM.

## 5. Storage: SSD and HDD

Storage devices retain programs, documents, and operating-system files when the computer is powered off.

- **HDD (Hard Disk Drive):** Stores data magnetically on rotating platters. It generally offers relatively low cost per gigabyte but has moving mechanical parts.
- **SSD (Solid-State Drive):** Uses flash memory and has no moving parts. It generally provides much faster access times than an HDD.
- **SATA:** A storage interface used by SATA SSDs and HDDs.
- **NVMe:** A storage protocol commonly used by SSDs connected through PCIe, including M.2 drives.

When an application is launched, its required code and data are read from storage and loaded into memory. Changes that must persist need to be saved to storage; unsaved work held only in memory may be lost if power is interrupted.

## 6. Graphics Processing Unit (GPU)

The GPU (Graphics Processing Unit) processes graphics and performs highly parallel computations.

- A **dedicated GPU** is a separate expansion card or chip with its own processing resources and often its own video memory (VRAM).
- An **integrated GPU** is built into or included with the CPU package or system-on-chip and typically uses system memory.
- GPUs are used for rendering, video processing, scientific computing, and many machine-learning workloads.

A dedicated GPU usually connects to the motherboard through PCIe. Some GPUs also require additional power cables directly from the PSU.

### PCIe data connection vs. GPU power

These connections serve different purposes:

- **PCIe** provides a high-speed data connection between the GPU and the rest of the system. The PCIe slot also supplies a limited amount of electrical power.
- **Additional PSU cables**, when required by the GPU, provide the extra electrical power needed beyond the slot's power limit.

A data connection does not replace the need for sufficient electrical power.

## 7. Power Supply Unit (PSU)

The PSU converts AC power from the wall outlet into regulated DC power rails used by computer components.

It supplies power to the motherboard, CPU, storage devices, and (where applicable) the GPU and other components.

The motherboard also uses voltage regulator modules (VRMs) to convert and regulate incoming power for components that require lower, tightly controlled voltages.

A PSU must provide sufficient capacity and the correct connectors for the installed hardware.

## 8. Input/Output (I/O) Devices

I/O means Input/Output.

**Input devices** send data or commands to the computer:

- Keyboard
- Mouse
- Microphone
- Scanner
- Webcam

**Output devices** present information from the computer:

- Monitor
- Speakers
- Printer
- Headphones

Some devices, such as a touchscreen or network adapter, can perform both input and output functions.

## 9. BIOS and UEFI Firmware

BIOS (Basic Input/Output System) and UEFI (Unified Extensible Firmware Interface) are firmware interfaces used to initialize hardware and begin the boot process. Modern computers commonly use UEFI.

At a high level, the startup sequence is:

1. The power button initiates the system's power-on sequence.
2. The PSU provides the required power signals and voltage rails.
3. The CPU begins executing firmware instructions.
4. UEFI initializes essential hardware and performs startup checks.
5. The firmware selects a boot device and starts a boot manager or bootloader.
6. The bootloader loads the operating-system kernel.
7. The operating system initializes drivers and services and eventually presents the user interface.

The exact sequence and details vary by platform and operating system.

## 10. How the components work together

Example: launching an application.

1. The application is stored on an SSD or HDD.
2. The operating system reads the required program files from storage.
3. The program's code and data are placed in RAM.
4. The CPU executes the program's instructions, using registers and cache as needed.
5. If graphics processing is required, the CPU and operating system coordinate work with the GPU.
6. The GPU sends rendered frames to the display through the graphics output connection.
7. When the user saves a file, the application and operating system write the changes to storage.

## 11. Practical comparison: RAM capacity and CPU cores

Consider two hypothetical computers:

| Component | Computer A | Computer B |
|---|---:|---:|
| RAM | 8 GB | 32 GB |
| CPU cores | 8 | 4 |

For a workload involving many applications, Docker containers, browser tabs, and a machine-learning environment, Computer B may be more suitable because it has substantially more RAM.

However, Computer A may perform better in workloads that can use its additional CPU cores and do not require more than 8 GB of RAM. Actual performance also depends on CPU architecture, clock speeds, memory bandwidth, GPU, storage, and software.

There is no universally better configuration without knowing the workload.

## 12. Key terminology

| Term | Meaning |
|---|---|
| CPU | Central Processing Unit |
| GPU | Graphics Processing Unit |
| RAM | Random Access Memory |
| SSD | Solid-State Drive |
| HDD | Hard Disk Drive |
| PSU | Power Supply Unit |
| PCB | Printed Circuit Board |
| PCIe | Peripheral Component Interconnect Express |
| VRAM | Video Random Access Memory |
| BIOS | Basic Input/Output System |
| UEFI | Unified Extensible Firmware Interface |
| I/O | Input/Output |
| VRM | Voltage Regulator Module |

## 13. Study tasks

- [ ] Explain the role of the CPU, motherboard, RAM, storage, GPU, and PSU in my own words.
- [ ] Describe the difference between RAM and SSD/HDD storage.
- [ ] Explain why CPU cores and RAM capacity are different resources.
- [ ] Describe the difference between a PCIe data connection and an additional GPU power cable.
- [ ] List three input devices and three output devices.
- [ ] Describe the main stages of the computer boot process.
- [ ] Draw a block diagram showing how the main components connect.
- [ ] Identify the CPU, RAM, storage, GPU, and PSU in a desktop computer.

## 14. Reflection

- Which hardware component was easiest to understand?
- Which concept needs further study?
- Can I explain how a program moves from storage into RAM and is executed by the CPU?
- Can I distinguish data communication from electrical power delivery?

## References

- [HowStuffWorks — Computer Hardware](https://computer.howstuffworks.com/)
- [Intel — PC Components and Technologies](https://www.intel.com/)
- [Microsoft Learn — Windows Memory Management](https://learn.microsoft.com/en-us/windows/win32/memory/memory-management)

**Note:** This document is an introductory learning resource. Component specifications and behavior vary by hardware generation and platform.

# Tuesday — CPU, Memory, and Storage

**Week:** 02  
**Date:** 2026-12-08  
**Status:** Completed  
**Goal:** Understand the roles and relationships of the CPU, cores, threads, clock speed, cache, RAM, memory channels, and storage technologies.

## 1. Central Processing Unit (CPU)

The CPU (Central Processing Unit) executes program instructions and performs arithmetic, logical, and control operations. It works with data held in registers, cache, and main memory.

A CPU is not defined by clock speed alone. Its performance also depends on its microarchitecture, instruction throughput, number of cores, cache behavior, memory subsystem, power and thermal limits, and the workload being executed.

## 2. Cores, threads, and logical processors

- **CPU:** The processor package or processing unit installed in the system.
- **Core:** A physical execution unit within the CPU. A multi-core processor contains multiple cores capable of executing instruction streams concurrently.
- **Software thread:** A sequence of instructions within a process that the operating system can schedule for execution.
- **Hardware thread / hardware execution context:** A context supported by a CPU core. Some processors support Simultaneous Multithreading (SMT), allowing one physical core to maintain more than one hardware thread.
- **Logical processor:** A processing context presented by the CPU to the operating system for scheduling. With SMT enabled, one physical core may appear as two logical processors.

**Example:** A processor reported as 4 physical cores and 8 logical processors commonly supports two hardware execution contexts per core through SMT. This does not mean it has eight physical cores or twice the performance of a four-core processor without SMT.

The operating system scheduler assigns software threads to available logical processors. A CPU core does not simply divide all program tasks by itself.

## 3. Clock speed and clock cycles

Clock speed describes the rate of the processor's clock signal and is commonly expressed in hertz (Hz), megahertz (MHz), or gigahertz (GHz).

```text
1 GHz = 1,000,000,000 cycles per second
```

For example, 2.8 GHz represents approximately 2.8 billion clock cycles per second.

A clock cycle is a timing interval used to coordinate processor operations. **One clock cycle is not necessarily equal to one completed instruction.** An instruction may require multiple cycles, while a modern processor may complete multiple instructions in one cycle.

### Instructions Per Cycle (IPC)

IPC is the average number of instructions completed per clock cycle for a given workload and processor. It is affected by the processor architecture, instruction mix, dependencies, cache and memory behavior, and other factors.

A higher clock speed does not automatically make one CPU faster than another in every application. Clock speed, IPC, core count, and workload all matter.

## 4. CPU cache

Cache is a small, high-speed memory located inside or very close to the CPU. It keeps copies of data and instructions that the processor may need soon, reducing the average time required to access them.

Common cache levels:

- **L1:** Usually the smallest and fastest cache level, often split into instruction and data caches.
- **L2:** Usually larger than L1 and typically slower.
- **L3:** Usually larger again and often shared among multiple CPU cores, depending on the processor design.

A **cache hit** occurs when the requested data is found in the relevant cache. A **cache miss** occurs when it is not found there and must be obtained from another level of the memory hierarchy.

Cache is commonly implemented using SRAM, which is fast but takes more chip area per bit than DRAM. It is therefore not practical to use cache technology for all of a computer's main memory capacity.

## 5. RAM — Random Access Memory

RAM is the computer's main working memory. The operating system and applications place code and data in RAM so that the CPU can access the information they need while programs are running.

Important characteristics:

- RAM is generally **volatile memory**: its contents are lost when power is removed.
- Main system memory in typical PCs uses **DRAM (Dynamic RAM)**.
- DRAM stores bits as electrical charge in memory cells and requires periodic refresh.
- RAM capacity is commonly measured in gigabytes (GB).

### RAM and persistent storage

When an application starts, the operating system reads the required program code and data from persistent storage and loads/maps the necessary parts into memory. The CPU then executes instructions and accesses data through the memory hierarchy.

Not every file on an SSD is loaded into RAM at once. Data is brought into memory as required. Changes that need to persist must be saved to storage; unsaved work held only in volatile memory may be lost if power is interrupted.

An SSD is non-volatile, but this does not make it immune to failure or data loss. Important data still needs backups.

## 6. Memory hierarchy

A simplified hierarchy from the CPU's closest storage to long-term storage is:

1. CPU registers
2. CPU cache (L1, L2, L3)
3. Main memory (RAM)
4. SSD or HDD storage

In general, memory closer to the CPU is faster, smaller, and more expensive per byte. Storage devices provide much larger persistent capacity but have higher access latency than RAM.

## 7. DDR memory and data rate

DDR means **Double Data Rate**. DDR memory transfers data on both the rising and falling edges of the memory clock signal.

For example, DDR4-3200 is rated for 3,200 million transfers per second (3,200 MT/s). The underlying memory clock is approximately 1,600 MHz because two data transfers occur per clock cycle.

Do not confuse:
- **Clock frequency**, measured in MHz or GHz.
- **Transfer rate**, measured in MT/s.

## 8. Single Channel and Dual Channel

Memory channels describe the data paths between the memory controller and memory modules.

- **Single Channel:** One 64-bit memory channel is active.
- **Dual Channel:** Two 64-bit memory channels can operate in parallel when the CPU, motherboard, module configuration, and slot placement support it.

Dual Channel can increase theoretical memory bandwidth. With two channels operating at the same data rate, theoretical bandwidth can be approximately twice that of one channel. This does not mean overall application performance doubles.

Having two RAM modules does not by itself guarantee Dual Channel operation. Platform support and correct module placement matter; consult the motherboard or system documentation.

### Theoretical bandwidth example

For DDR4-3200 on one 64-bit channel:

```text
3,200 MT/s × 8 bytes = 25,600 MB/s = 25.6 GB/s
```

For two channels at the same data rate:

```text
2 × 25.6 GB/s = 51.2 GB/s
```

These are theoretical peak transfer rates; real-world bandwidth is affected by workload and system behavior.

## 9. Storage technologies

Storage retains programs, documents, and operating-system files when the computer is powered off.

### HDD — Hard Disk Drive

- Stores data magnetically on rotating platters.
- Uses moving mechanical parts, including read/write heads.
- Typically offers relatively low cost per gigabyte and large capacities.
- Has higher access latency than SSDs and is more sensitive to physical shock.

### SATA SSD — Solid-State Drive

- Uses NAND flash memory and has no moving mechanical parts.
- Communicates through the SATA storage interface.
- Generally provides much lower access latency and higher performance than a traditional HDD.
- Its maximum throughput is limited by the SATA interface.

### NVMe SSD

- Uses NAND flash memory.
- Uses the NVMe protocol, commonly over a PCIe connection.
- Can provide higher bandwidth and lower latency than SATA SSDs, depending on the drive and PCIe generation.
- Is commonly available in the M.2 form factor.

**Important distinction:** M.2 is a physical form factor/connector specification, while NVMe is a storage protocol. An M.2 drive may use SATA or NVMe; M.2 does not automatically mean NVMe.

## 10. Comparison: HDD, SATA SSD, and NVMe SSD

| Characteristic | HDD | SATA SSD | NVMe SSD |
|---|---|---|---|
| Storage technology | Magnetic platters | NAND flash | NAND flash |
| Moving parts | Yes | No | No |
| Common interface/protocol | SATA | SATA | NVMe over PCIe |
| Access latency | Higher | Lower | Typically lower |
| Typical performance | Lowest of the three | Higher than HDD | Can be higher than SATA SSD |

The actual performance depends on the specific drive, interface version, workload, and system configuration.

## 11. Key distinctions reviewed

| Concept | Important distinction |
|---|---|
| CPU core vs. thread | A core is a physical execution unit; a software thread is a sequence of instructions scheduled by the OS. |
| Physical cores vs. logical processors | SMT can expose more logical processors than physical cores. |
| Clock speed vs. instructions | A clock cycle is not the same as one completed instruction. |
| Cache vs. RAM | Cache is smaller and faster; RAM provides larger working capacity. |
| RAM vs. SSD | RAM is volatile working memory; SSD is non-volatile persistent storage. |
| M.2 vs. NVMe | M.2 is a form factor; NVMe is a protocol. |

## 12. Self-assessment

- [x] Explain the difference between a CPU, a physical core, a software thread, and a logical processor.
- [x] Interpret a processor with 4 physical cores and 8 logical processors.
- [x] Explain what a clock speed of 2.8 GHz represents.
- [x] Explain why clock speed alone does not determine CPU performance.
- [x] Describe the purpose of L1, L2, and L3 cache.
- [x] Explain why cache is not used to provide all main memory capacity.
- [x] Explain why RAM is volatile and SSD storage is non-volatile.
- [x] Describe the purpose of DDR and the difference between MT/s and MHz.
- [x] Explain the benefit and requirements of Dual Channel memory.
- [x] Distinguish HDD, SATA SSD, and NVMe SSD.
- [x] Explain why M.2 does not necessarily mean NVMe.

## 13. Reflection

- Can I explain how software threads are scheduled onto logical processors?
- Can I describe the relationship between clock speed, clock cycles, and IPC?
- Can I explain how cache, RAM, and storage work together?
- Can I estimate theoretical memory bandwidth from a data rate and channel width?
- Can I distinguish a storage form factor from its interface or protocol?

## References

- [Microsoft Learn — Processes and Threads](https://learn.microsoft.com/en-us/windows/win32/procthread/processes-and-threads)
- [Intel — Processor Basics](https://www.intel.com/content/www/us/en/gaming/resources/cpu-clock-speed.html)
- [Micron — DRAM](https://www.micron.com/products/memory/dram)
- [NVM Express — Specifications](https://nvmexpress.org/specifications/)

**Note:** This document provides introductory concepts. Exact cache organization, memory support, channel behavior, and storage performance depend on the processor, motherboard, memory modules, and drive model.

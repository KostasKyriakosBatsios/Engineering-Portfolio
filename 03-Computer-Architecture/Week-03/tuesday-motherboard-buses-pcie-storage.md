# Tuesday — Motherboard, Buses, PCIe, Storage Interfaces, and Expansion Slots

**Week:** 03  
**Date:** 2026-12-15  
**Status:** Completed  
**Goal:** Understand how a motherboard physically and electrically connects system components, how communication is represented in a simplified bus model, and how PCIe, SATA, NVMe, M.2, and expansion slots differ.

## 1. Motherboard as a PCB

A motherboard is a complex **Printed Circuit Board (PCB)**. It is not merely a mounting surface for components. It provides mechanical mounting, electrical connections, signal routing, and power distribution for the computer.

Typical motherboard elements include:

- CPU socket and memory slots
- PCIe expansion slots
- M.2 and SATA connectors
- Chipset and supporting controllers
- Voltage-regulator and power-delivery circuitry
- Copper traces and internal copper layers
- Power connectors and headers

A motherboard contains multiple conductive copper paths and, usually, multiple PCB layers. Their layout is designed to carry power and route signals while meeting electrical and timing requirements.

## 2. Power paths and signal paths

Power delivery and data communication both involve electrical behavior, but they serve different purposes.

- **Power traces / power planes:** Part of the power-delivery network. They distribute electrical power at the required voltage and current to components and circuits.
- **Signal traces:** Conductive paths that carry electrical signals representing information or control.
- **Ground / reference planes:** Provide a reference and return path for signals and power, and help control electrical behavior.

The distinction is about the circuit's purpose and how the electrical quantities are used. A data signal is not simply the same thing as the power supplied to a component.

## 3. Buses — a useful introductory model

A **bus** is a communication system that carries information between components. In a traditional, simplified computer-architecture model, bus functions are often grouped into three categories:

| Bus | Main purpose | Question it answers |
|---|---|---|
| Address Bus | Identifies a memory or I/O location | Where? |
| Data Bus | Carries the actual data | What information? |
| Control Bus | Carries command and timing/control signals | What operation? |

### Example: simplified memory read

1. The CPU's memory controller initiates a request for a particular memory address.
2. Address information identifies the requested location.
3. Control/command information indicates that a read operation is required.
4. The memory system performs the access.
5. The requested data is returned to the processor through the memory data interface.

### Example: simplified memory write

1. Address information identifies the destination location.
2. Data information carries the value to be written.
3. Control/command information indicates a write operation.

**Important qualification:** Address, data, and control are useful functional categories for understanding communication. They do not necessarily correspond to three separate, shared physical buses in every modern computer. Modern memory interfaces and high-speed interconnects use more complex signalling, protocols, channels, and timing rules.

## 4. PCI Express (PCIe)

**PCI Express (PCIe)** is a high-speed serial interconnect used to connect devices such as:

- Graphics cards (GPUs)
- Network interface cards
- Sound cards
- Storage controllers
- NVMe SSDs

A PCIe connection is made up of one or more **lanes**. A lane provides a full-duplex communication path, with separate transmit and receive differential signal pairs.

Common link-width labels include:

- **x1:** 1 lane
- **x4:** 4 lanes
- **x8:** 8 lanes
- **x16:** 16 lanes

For links of the same PCIe generation and under comparable conditions, the theoretical bandwidth scales with the number of lanes. Therefore, an x16 link has four times the theoretical bandwidth of an x4 link in the same direction.

PCIe bandwidth also depends on the **generation** (for example, Gen 3, Gen 4, or Gen 5). Link width alone does not determine the total bandwidth.

**Remember:**
- Lane count (x1, x4, x8, x16) describes link width.
- PCIe generation describes the signalling capability of each lane.
- Actual negotiated link width and generation depend on the device, slot, platform, and configuration.

## 5. Physical slot size versus electrical lane count

A motherboard may have a long PCIe slot with a physical x16 form factor, while the slot is electrically wired for fewer lanes, such as x8 or x4.

For example:
- A physical x16 slot wired as x8 provides up to an x8 link, subject to device and platform support.
- The unused positions in the long connector do not necessarily carry additional lanes or serve another device.

Some motherboards also share or bifurcate PCIe lanes between slots or other onboard devices. In such a configuration, installing another device or using another slot may change the lane allocation (for example, from x16 to x8/x8).

Always consult the motherboard manual and its slot-sharing notes. The physical length of a slot is not sufficient to determine its electrical configuration.

## 6. SATA, NVMe, and M.2

These terms describe different aspects of storage connectivity.

### SATA

SATA is an interface used by storage devices such as 2.5-inch SATA SSDs and HDDs. A SATA SSD uses NAND flash memory but communicates through the SATA interface.

### NVMe

NVMe is a protocol designed for non-volatile storage devices and commonly operates over PCIe. NVMe SSDs can make use of PCIe bandwidth and parallelism.

### M.2

M.2 is a physical form factor and connector specification. An M.2 SSD may use:
- **SATA**, or
- **NVMe over PCIe**.

Therefore, **M.2 does not automatically mean NVMe**.

A motherboard's M.2 socket must support the drive's interface/protocol. Not every M.2 socket supports both SATA and PCIe/NVMe drives. Check the motherboard documentation before purchasing or installing a drive. Connector keying can help identify compatibility, but the product specifications remain authoritative.

## 7. Expansion slots

Expansion slots allow additional hardware to be installed in a computer. Modern desktop motherboards primarily use PCIe slots for add-in cards.

Examples include:
- GPU
- Network interface card
- Sound card
- Storage or RAID controller
- Other specialist expansion cards

The required lane count depends on the device's bandwidth needs and the platform's design. A GPU commonly uses a wider PCIe link than a basic network card, but the actual requirement depends on the specific model and workload.

## 8. Key distinctions reviewed

| Terms | Correct distinction |
|---|---|
| Power path vs. signal path | Power is distributed to operate circuits; signal paths carry information or control. |
| Address vs. data vs. control | Location, information, and operation. |
| PCIe lane count vs. generation | Link width versus per-lane signalling capability. |
| Physical x16 vs. electrical x8 | Connector length versus the number of lanes actually wired/available. |
| SATA vs. NVMe | Different storage interfaces/protocols. |
| M.2 vs. NVMe | Physical form factor/connector versus storage protocol. |

## 9. Self-assessment

- [x] Explain why a motherboard is a complex PCB rather than only a mounting board.
- [x] Distinguish power-delivery paths from signal paths.
- [x] Explain the simplified roles of address, data, and control bus functions.
- [x] Explain why a memory request needs both a location and an operation.
- [x] Explain what PCIe lanes represent.
- [x] Compare x4 and x16 theoretical bandwidth when generation is the same.
- [x] Distinguish PCIe physical slot size from electrical lane count.
- [x] Explain how lane sharing can affect available PCIe width.
- [x] Distinguish SATA, NVMe, and M.2.
- [x] Explain why an M.2 SATA-only socket cannot operate an NVMe-only drive.

## 10. Reflection and topics to revisit

- Can I explain the motherboard's role without saying that it actively decides where every item of data goes?
- Can I describe a simplified CPU-to-memory read and write operation?
- Can I check a motherboard specification to identify the electrical width of each PCIe slot?
- Can I verify whether an M.2 socket supports SATA, PCIe/NVMe, or both?
- What additional details would I need before deciding whether a particular GPU or SSD is compatible with a motherboard?

**Note:** This document uses introductory models to build understanding. Real motherboard layouts, memory signalling, PCIe lane allocation, and storage compatibility depend on the exact processor and motherboard design. Always verify a specific configuration against its technical documentation.

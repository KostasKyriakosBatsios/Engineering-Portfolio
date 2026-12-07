# Engineering Portfolio

A 12-month, hands-on learning journey to refresh and strengthen my engineering foundations across **electronics, computer systems, networking, and IT support**.

The portfolio records practical work, calculations, simulations, scripts, test results, and lessons learned. The focus is on understanding and applying engineering principles rather than only completing theoretical lessons.

## Objectives

- Rebuild core electrical and electronics knowledge from first principles.
- Develop practical troubleshooting skills for PCs, operating systems, and networks.
- Learn through simulations, labs, small projects, and clear technical notes.
- Document progress, design decisions, test results, and lessons learned.
- Build a portfolio of work that demonstrates practical engineering and IT capabilities.

## Learning approach

- Approximately 8 hours per week.
- Start with fundamentals and increase complexity gradually.
- Prefer hands-on work, simulation, and targeted theory.
- Explain concepts in my own words and verify results independently.
- Use AI as a supporting tool, not as a substitute for understanding.
- Keep machine-specific reports and personal device information out of the public repository.

## Weekly study rhythm

| Day | Duration | Focus |
|---|---:|---|
| Monday | 1 hour | Electronics theory |
| Tuesday | 1 hour | IT / computer systems |
| Wednesday | Rest | No scheduled study |
| Thursday | 1 hour | Electronics exercises |
| Friday | 1 hour | IT practical study |
| Saturday | 3 hours | Main lab or project |
| Sunday | 1 hour | Review and documentation |

## Repository map

| Area | Focus |
|---|---|
| `01-Electrical-Circuits` | Electrical quantities, DC circuits, series and parallel networks |
| `02-Analog-Digital-Electronics` | Analog and digital fundamentals |
| `03-Computer-Architecture` | PC hardware and computer organization |
| `04-Embedded-Systems` | Microcontrollers, interfaces, sensors |
| `05-PCB-Design` | Schematics and PCB design |
| `06-Computer-Networks` | TCP/IP, subnetting, switching, routing |
| `07-Windows-Administration` | Windows administration and troubleshooting |
| `08-Linux` | Linux fundamentals and administration |
| `09-PowerShell-Python` | Scripting and IT automation |
| `10-Troubleshooting` | Structured diagnosis and technical reports |
| `Final-Project` | Integrated projects and engineering deliverables |

## Current progress

### Week 01 — Foundations

- [x] Electrical quantities and Ohm's Law notes
- [x] Electrical fundamentals exercises (5/5 correct)
- [x] PC architecture and hardware theory
- [x] Practical PC hardware inspection and documentation

### Week 02 — Series and Parallel Circuits

- [x] Series resistance and circuit-current calculations
- [x] Parallel equivalent resistance and branch-current calculations
- [x] Derivation of the two-resistor parallel formula
- [x] Verification of the example circuits using Falstad

**Week 02 notes:** [Monday — Series and Parallel Circuits](01-Electrical-Circuits/Week-02/monday-series-parallel-circuits.md)

### Project C — IT Diagnostic Toolkit

**Current stage:** Stage 1 — Hardware Inventory Report Generator

- [x] PowerShell collection of CPU information
- [x] Physical RAM inventory
- [x] Physical storage device inventory
- [x] Automatic generation of a TXT hardware report
- [x] Public project documentation and report exclusion through `.gitignore`

Project files:
- [Project overview and execution instructions](Final-Project/Project-C-IT-Diagnostic-Toolkit/README.md)
- [Hardware inventory script](Final-Project/Project-C-IT-Diagnostic-Toolkit/hardware_inventory.ps1)
- [Report exclusion rule](Final-Project/Project-C-IT-Diagnostic-Toolkit/.gitignore)

**Next development steps:** extend the toolkit with Windows diagnostics, network diagnostics, structured troubleshooting, and further testing. The current script is the first functional stage, not the finished toolkit.

## Documentation standard

For each topic or project, record:

1. Concepts explained in my own words
2. Important formulas, units, and assumptions
3. Worked examples, lab steps, or commands
4. Results, screenshots, and observations where relevant
5. Problems encountered, hypotheses tested, and how they were diagnosed
6. Questions to revisit and possible improvements

## Safety and privacy

- Do not experiment with mains-voltage circuits. Use circuit simulation for electrical labs unless working under appropriate supervision and with suitable equipment.
- Do not commit machine-specific hardware reports, serial numbers, recovery keys, or other sensitive device information.
- Keep generated local reports excluded from version control unless they have been reviewed and sanitized.

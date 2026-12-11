# Friday — Windows Performance Investigation

**Week:** 02  
**Date:** 2026-12-11  
**Status:** Completed  
**Goal:** Use Windows Task Manager to observe CPU, memory, and storage behavior at idle and under a light real-world workload, then identify which processes account for CPU activity.

## 1. Method

Used **Task Manager → Performance** to inspect CPU, Memory, and Disk. Repeated the observations after opening several browser tabs and Visual Studio Code (VS Code), and while using or updating applications.

Used **Task Manager → Processes**, sorted by CPU, to identify processes contributing to CPU activity.

The observations below summarize the exercise without publishing a detailed hardware inventory or a machine-specific performance snapshot.

## 2. CPU observations

### Idle and workload observations

- CPU utilization was low during the initial idle observation.
- Opening several browser tabs together with VS Code caused a brief peak in total CPU utilization; it dropped markedly afterward.
- During a browser refresh, Brave appeared near the top of the Processes CPU list.
- VS Code showed increased process-level CPU activity during file editing and a temporary increase during an update.
- When VS Code was left idle, its process-level CPU activity was lower than during typing or modifying a file.

### Interpretation

The observations show short-lived increases in CPU activity during application startup, browser page refreshes, file editing, and software updating. The rapid decline after the initial peaks suggests that the high utilization was transient in this test.

A process-level CPU percentage in the **Processes** tab describes the selected process. It is not the same as the overall CPU utilization shown under **Performance → CPU**. These two measurements should not be treated as interchangeable.

Potential contributors to VS Code activity include editor services, language analysis, IntelliSense, extensions, and file operations. The exact contributing VS Code sub-process or extension was not isolated in this session, so no single cause is confirmed.

## 3. Memory observations

Memory use increased when the browser tabs and VS Code were active, while a substantial amount of memory remained available in the observed workload.

Important distinctions:
- **In use** describes memory currently being used by applications and the operating system.
- **Available** includes memory that can be supplied to applications without requiring immediate paging.
- **Committed** is a virtual-memory commitment measurement and is not the same as installed physical RAM.
- **Cached** memory is used to keep recently accessed data readily available; it should not simply be added to the In use figure as though it were separate physical memory.

### Interpretation

No obvious memory pressure was indicated by the observations. This is a snapshot-based interpretation, not a long-duration memory-leak test.

## 4. Storage observations

Task Manager showed low disk activity during the captured idle and light-workload observations.

### Understanding a Disk entry with multiple drive letters

Task Manager can show more than one drive letter beside a single physical disk entry. This indicates that the listed volumes are associated with that physical disk; it does not mean that the drive letters necessarily represent separate physical drives.

To inspect the exact volume and partition layout, use **Disk Management**. Do not change, format, delete, or resize partitions as part of this observation exercise.

### Interpretation

The disk showed very little activity during the observations. These readings do not establish maximum SSD performance or overall drive health; a workload benchmark and a separate health check would be needed for those conclusions.

## 5. Overall findings

- CPU activity increased during application startup, browser refreshes, editing, and updating, but the observed peaks dropped quickly.
- Brave and VS Code appeared among the leading CPU-consuming processes during their respective tasks.
- VS Code's process-level CPU activity was higher during file editing than while idle.
- Memory use increased during the workload while available memory remained sufficient for the observed tasks.
- Disk activity remained low during the observations.

**Conclusion:** No sustained CPU, memory, or disk bottleneck was identified in this short test. This is not a full performance benchmark or a hardware health assessment.

## 6. Troubleshooting workflow practiced

1. **Observe:** Record system utilization at idle.
2. **Apply a workload:** Open applications and perform ordinary user tasks.
3. **Compare:** Record how CPU, memory, and disk activity change.
4. **Identify:** Sort the Processes list by CPU to find the process contributing to activity.
5. **Distinguish:** Compare process-level CPU usage with total system CPU utilization.
6. **Interpret cautiously:** A brief peak is not automatically a fault; look for sustained utilization and user-visible symptoms.
7. **Verify:** Use a suitable focused test before concluding that a component is a bottleneck.

## 7. Self-assessment

- [x] Inspect CPU utilization, speed, cores, and logical processors.
- [x] Inspect memory in use, available, committed, and cached.
- [x] Inspect disk active time, response time, and transfer activity.
- [x] Compare idle observations with an ordinary application workload.
- [x] Identify the leading CPU process using Task Manager.
- [x] Distinguish process-level CPU usage from total CPU utilization.
- [x] Explain why a short CPU peak is not, by itself, evidence of a fault.
- [x] Recognize that multiple drive letters can be associated with one physical disk entry.

## 8. Reflection

- Which additional measurement would help determine whether a CPU peak is causing a user-visible performance problem?
- How could Resource Monitor or Process Explorer help identify a specific process or sub-process?
- What additional checks would be required before concluding that an SSD is healthy?
- How would a longer observation help distinguish a temporary workload peak from a persistent issue?

## Privacy note

This public portfolio records the diagnostic method and general findings, not the computer's exact hardware inventory, device identifiers, or detailed machine-specific performance snapshot.

**Note:** The observations are from a learning exercise and should not be generalized to other computers or treated as a formal benchmark.

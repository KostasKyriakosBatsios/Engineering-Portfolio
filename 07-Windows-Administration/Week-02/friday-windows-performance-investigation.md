# Friday — Windows Performance Investigation

**Week:** 02  
**Date:** 2026-12-11  
**Status:** Completed  
**Goal:** Use Windows Task Manager to observe CPU, memory, and storage behavior at idle and under a light real-world workload, then identify which processes account for CPU activity.

## 1. Method

Used **Task Manager → Performance** to inspect CPU, Memory, and Disk. Repeated the observations after opening several browser tabs and Visual Studio Code (VS Code), and while using or updating applications.

Used **Task Manager → Processes**, sorted by CPU, to identify processes contributing to CPU activity.

The measurements below are observations from this test session, not a standardized benchmark.

## 2. CPU observations

### Idle observation

- CPU utilization at the initial idle check: approximately 2–4%.
- The processor was reported with 6 cores and 6 logical processors.
- The displayed current speed was approximately 2.81 GHz.

### Workload observations

- Opening several browser tabs together with VS Code caused a brief CPU peak of up to 100%; utilization then dropped markedly.
- During a browser refresh, Brave appeared at the top of the Processes CPU list, with an observed value around 31.8%.
- VS Code showed a short peak of approximately 40% during the combined workload.
- During a separate VS Code-only observation, the **VS Code process** showed:
  - Idle: approximately 0–6.2%.
  - Typing or modifying a file: approximately 13.5–30%.
- During a VS Code update, total CPU utilization was also observed reaching 100% temporarily.

### Interpretation

The observations show short-lived increases in CPU activity during application startup, browser page refreshes, file editing, and software updating. The rapid decline after the initial peaks suggests that the high utilization was transient in this test.

A process-level CPU percentage in the **Processes** tab describes the selected process. It is not the same as the overall CPU utilization shown under **Performance → CPU**. These two measurements should not be treated as interchangeable.

Potential contributors to VS Code activity include editor services, language analysis, IntelliSense, extensions, and file operations. The exact contributing VS Code sub-process or extension was not isolated in this session, so no single cause is confirmed.

## 3. Memory observations

The initial observation and the later workload observation were:

| Measurement | Initial observation | During workload |
|---|---:|---:|
| In use | 5.3 GB | 6.7 GB |
| Available | 10.6 GB | 9.2 GB |
| Committed | 6.8 / 16.9 GB | 8.5 / 16.9 GB |
| Cached | 8.3 GB | 8.6 GB |
| Hardware compressed | 47.6 MB | 32.4 MB |

### Interpretation

- Memory in use increased by approximately 1.4 GB during the workload.
- Available memory decreased, but approximately 9.2 GB remained available in the later observation.
- The committed value is a commitment limit measurement, not a direct measure of installed physical RAM.
- Cached memory is used to keep recently accessed data readily available; it should not simply be added to the In use figure as though it were separate physical memory.

No obvious memory pressure was indicated by these observations. This is a snapshot-based interpretation, not a long-duration memory-leak test.

## 4. Storage observations

The Task Manager entry appeared as **Disk 0 (C: E:)**, and the device type was reported as NVMe SSD.

Observed activity was low:

- Active time at the initial check: approximately 0–2%.
- Average response time at the initial check: approximately 0–3 ms.
- Read activity was 0 KB/s during the idle observation.
- Write activity remained very low, with observed peaks of approximately 175–260 KB/s.

### Understanding the Disk 0 (C: E:) label

Task Manager can show more than one drive letter beside a single physical disk entry. This indicates that the listed volumes are associated with that physical disk; it does not mean that C: and E: are necessarily separate physical drives.

To inspect the exact volume and partition layout, use **Disk Management**. Do not change, format, delete, or resize partitions as part of this observation exercise.

### Interpretation

The disk showed very little activity during the captured observations. These readings do not establish maximum SSD performance or overall drive health; a workload benchmark and a separate health check would be needed for those conclusions.

## 5. Overall findings

- CPU activity increased during application startup, browser refreshes, editing, and updating, but the observed peaks dropped quickly.
- Brave and VS Code appeared among the leading CPU-consuming processes during their respective tasks.
- VS Code's process-level CPU usage was higher during file editing than while idle.
- Memory usage increased during the workload, while a substantial amount remained available.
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

**Note:** All measurements are snapshots from a learning exercise. They should not be generalized to other computers or treated as a formal benchmark.

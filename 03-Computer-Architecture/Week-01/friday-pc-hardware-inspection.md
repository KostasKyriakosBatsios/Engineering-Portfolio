# Friday — PC Hardware Inspection Methodology

**Week:** 01  
**Date:** 2026-12-04  
**Status:** Completed  
**Goal:** Learn a repeatable, read-only process for inspecting a Windows computer's hardware, firmware, storage layout, and device status, then document the method without publishing machine-specific inventory data.

> **Privacy note:** This document records the inspection procedure only. It intentionally contains no hardware values, device model, serial number, asset tag, hostname, user account, IP or MAC address, disk identifier, BitLocker recovery information, screenshots, or command output from any individual computer.

## 1. Inspection principles

A reliable hardware inspection should be:

- **Read-only:** collect information without changing drivers, firmware, partitions, encryption, or device configuration.
- **Evidence-based:** distinguish observed information from assumptions and unverified details.
- **Repeatable:** use the same tools and commands so another technician can reproduce the inspection.
- **Privacy-aware:** do not publish identifiers or raw output that could disclose information about a particular device.
- **Least-privilege:** use a standard account for ordinary inspection where possible. Use an authorized administrator account only when the operating system requires elevation for a task. Never attempt to bypass organizational permissions.

The purpose is to understand the computer and identify possible issues, not to make configuration changes.

## 2. Inspection workflow

### Step 1 — Task Manager: quick performance overview

1. Open Task Manager with `Ctrl + Shift + Esc`.
2. Select **Performance**.
3. Inspect **CPU**, **Memory**, **Disk**, and **GPU**.
4. Record the component categories and the meaning of the displayed metrics.

What to learn:

- CPU utilization is different from CPU core count.
- Installed memory capacity is different from memory currently in use.
- Disk activity is different from disk capacity.
- Integrated and dedicated GPUs have different memory architectures.

Task Manager is a quick overview. It does not replace a detailed inventory.

### Step 2 — System Information: system and firmware details

1. Press `Win + R`.
2. Run `msinfo32`.
3. Select **System Summary**.
4. Review the processor description, installed memory, BIOS mode, baseboard fields, and system model.

Interpretation notes:

- **BIOS Mode** commonly reports UEFI or Legacy.
- UEFI is a firmware interface; it is not the same thing as a disk partition scheme.
- Baseboard and system model fields identify platform information, but they should not automatically be treated as a complete retail motherboard specification.
- A frequency value shown in a system summary is not necessarily a live measurement of the processor's current clock.

Do not copy serial numbers, UUIDs, Windows Product IDs, or other unique identifiers into public documentation.

### Step 3 — Device Manager: devices, drivers, and controllers

1. Open Device Manager with `Win + X` → **Device Manager**.
2. Expand these categories:
   - **Processors**
   - **Display adapters**
   - **Disk drives**
   - **Network adapters**
   - **Storage controllers**
3. Look for warning symbols, unknown devices, disabled devices, and unexpected driver states.
4. Record category-level observations without publishing device-specific identifiers.

Interpretation notes:

- Windows may show multiple processor entries corresponding to logical processors. These entries do not mean the computer contains that many separate physical CPUs.
- **WAN Miniport** entries are logical Windows network interfaces used by networking components and services; they are not additional physical network cards.
- A storage controller is not an additional physical disk. Inspect **Disk drives** separately from **Storage controllers**.
- A warning icon is a clue requiring investigation, not proof of a particular hardware failure.

Do not uninstall, disable, update, or reconfigure devices during an inventory-only exercise.

### Step 4 — Disk Management: volumes and partition layout

1. Press `Win + R`.
2. Run `diskmgmt.msc`.
3. Identify the physical disk and review its volumes and partitions.
4. For the disk's partition style, right-click the disk label (for example, **Disk 0**) → **Properties** → **Volumes**.
5. Record whether the disk uses GPT or MBR and note the purpose of each visible partition.

Common GPT partition roles on a Windows installation include:

- **EFI System Partition:** stores boot files used by UEFI.
- **Microsoft Reserved Partition (MSR):** reserved space used by Windows disk management; it is not a normal user data volume.
- **Basic Data Partition:** commonly contains the Windows and user data volume.
- **Recovery Partition:** supports Windows recovery tools.

Not every partition is shown as a normal drive letter in File Explorer. Some partitions are hidden or have no drive letter, so Disk Management and PowerShell can present different levels of detail.

**Safety:** Do not select Initialize Disk, Format, Delete Volume, Extend Volume, Shrink Volume, or Change Drive Letter during this inspection. Do not alter BitLocker protection or partition layout.

### Step 5 — PowerShell: structured read-only inventory

Open PowerShell. Run the following commands individually and inspect the property names as well as the returned values.

#### CPU model, cores, and logical processors

```powershell
Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores,
        NumberOfLogicalProcessors, MaxClockSpeed
```

- **Name:** processor description.
- **NumberOfCores:** physical core count reported by Windows.
- **NumberOfLogicalProcessors:** logical processors presented to the operating system.
- **MaxClockSpeed:** a reported maximum/configured frequency value; it is not a live clock reading under current load.

For a separate current-frequency sample, inspect `CurrentClockSpeed`, remembering that the value can change with workload and power management.

#### Physical memory modules

```powershell
Get-CimInstance Win32_PhysicalMemory |
    Select-Object DeviceLocator, Capacity, Speed,
        ConfiguredClockSpeed
```

- **DeviceLocator:** slot or location label reported by firmware.
- **Capacity:** module capacity in bytes.
- **Speed:** reported memory speed.
- **ConfiguredClockSpeed:** configured speed reported for the module.

To display capacity in GiB:

```powershell
Get-CimInstance Win32_PhysicalMemory |
    Select-Object DeviceLocator,
        @{Name="CapacityGiB"; Expression={[math]::Round($_.Capacity / 1GB, 2)}},
        Speed, ConfiguredClockSpeed
```

The Windows CIM output does not by itself prove the active memory channel mode. Confirm dual-channel operation through a trusted system utility or platform documentation if that detail matters.

#### Physical disks and health status

```powershell
Get-PhysicalDisk |
    Select-Object FriendlyName, MediaType, BusType,
        HealthStatus, OperationalStatus, Size
```

- **MediaType:** media type reported by the storage subsystem.
- **BusType:** reported interface or bus type.
- **HealthStatus:** health summary exposed by the storage provider.
- **OperationalStatus:** operational state exposed by the storage provider.
- **Size:** reported capacity in bytes.

A status such as Healthy is useful evidence, but it is not a guarantee against future failure and does not replace backups or a full manufacturer diagnostic.

#### Disk partition style

```powershell
Get-Disk |
    Select-Object Number, PartitionStyle, OperationalStatus, Size
```

This provides a concise view of disk-level properties, including GPT or MBR.

#### Partition types and sizes

```powershell
Get-Partition -DiskNumber 0 |
    Select-Object PartitionNumber, DriveLetter, Type,
        @{Name="SizeGiB"; Expression={[math]::Round($_.Size / 1GB, 3)}},
        GptType
```

- **PartitionNumber:** partition index on the selected disk.
- **DriveLetter:** assigned drive letter, if any.
- **Type:** partition type as reported by Windows.
- **Size:** partition size in bytes.
- **GptType:** GPT type identifier, when applicable.

Change the disk number only after confirming which disk is being inspected. The command above is for reading information; it does not modify partitions.

#### Computer manufacturer and model

```powershell
Get-CimInstance Win32_ComputerSystem |
    Select-Object Manufacturer, Model
```

This command can expose device-identifying information. Keep its output local and do not paste it into a public report unless publication is explicitly intended and approved.

#### Optional — BitLocker protection status

Where the BitLocker PowerShell module is available and the account is authorized:

```powershell
Get-BitLockerVolume |
    Select-Object MountPoint, VolumeStatus,
        ProtectionStatus, EncryptionPercentage
```

Inspect status only. **Never display, copy, upload, or share a BitLocker recovery password or recovery key.**

## 3. PowerShell syntax: accessing object properties

PowerShell pipelines pass objects from one command to the next. The automatic variable `$_` represents the current object being processed in a pipeline.

Use a dot immediately after `$_` to access a property:

```powershell
$_.PropertyName
$_.Size
$_.Capacity
```

For example, this calculated property reads the current partition object's `Size` value:

```powershell
@{
    Name = "SizeGiB"
    Expression = { [math]::Round($_.Size / 1GB, 3) }
}
```

The dot is member-access syntax. An expression such as `$_*Size` uses the multiplication operator instead; it does not access the `Size` property.

When a result looks incorrect:

1. Check the exact command and punctuation.
2. Confirm that the object contains the expected property.
3. Test the property directly before adding calculations or formatting.
4. Compare a simple result with a second trusted view, such as System Information or Disk Management.
5. Only then investigate permissions, provider limitations, or hardware issues.

Do not assume that a zero or blank value automatically means an access-permission problem.

## 4. Permissions and elevation

Some Windows management consoles or operations require an elevated administrator session. Ordinary read-only queries may work without elevation, depending on the command, provider, device, and organizational policy.

A sound diagnostic method is:

1. Run a read-only query under the currently authorized account.
2. Note any explicit access-denied message or missing information.
3. If permitted and necessary, repeat the same query in an authorized elevated session.
4. Compare the results and record whether elevation changed the output.
5. Do not attempt administrative operations if the account is not authorized.

A syntax error, incorrect property name, unsupported provider field, and access-denied error are different problems and should be diagnosed separately.

## 5. Converting observations into a technical report

A good hardware inspection report should explain the procedure and the interpretation, not publish every raw command output.

Recommended report structure:

1. **Purpose and scope** — what was inspected and what was intentionally excluded.
2. **Tools used** — Windows utilities and read-only PowerShell commands.
3. **Inspection procedure** — the steps followed in a reproducible order.
4. **Interpretation** — what important fields mean and what they do not prove.
5. **Exceptions** — warnings, access-denied results, missing values, or ambiguous information.
6. **Safety and privacy** — confirmation that no configuration was changed and no sensitive identifiers were published.
7. **Next actions** — only the follow-up checks justified by the evidence.

Keep any personal inventory in a private, approved location. This public learning document intentionally does not contain a filled-in inventory or any output from a specific computer.

## 6. Troubleshooting checklist

- [ ] Confirm the system model and CPU through more than one suitable Windows view.
- [ ] Distinguish physical CPU cores from logical processors.
- [ ] Distinguish RAM capacity from current memory usage.
- [ ] Inspect each memory module and its reported configured speed.
- [ ] Distinguish physical disks from storage controllers.
- [ ] Identify physical and logical network interfaces.
- [ ] Check Device Manager for warning symbols and unknown devices.
- [ ] Identify the partition style and partition roles without modifying them.
- [ ] Distinguish a reported disk health summary from a complete diagnostic.
- [ ] Treat zero, blank, or missing values as clues to investigate rather than immediate proof of hardware failure or insufficient permissions.
- [ ] Keep serial numbers, UUIDs, asset tags, hostnames, usernames, IP/MAC addresses, product IDs, and recovery keys out of public documentation.

## 7. Learning reflection

- [ ] Explain the difference between a physical CPU core and a logical processor.
- [ ] Explain why Task Manager, Device Manager, Disk Management, System Information, and PowerShell show different views of the same computer.
- [ ] Explain the roles of the EFI System, Microsoft Reserved, Basic Data, and Recovery partitions.
- [ ] Explain the difference between an NVMe disk and its storage controller.
- [ ] Explain why WAN Miniports do not represent additional physical network cards.
- [ ] Use `$_.PropertyName` to access a property of the current pipeline object.
- [ ] Explain why a reported healthy disk status is not a substitute for backups.
- [ ] Describe how to distinguish a syntax issue from an access-permission issue.

## References

- [Microsoft Learn — Get-CimInstance](https://learn.microsoft.com/en-us/powershell/module/cimcmdlets/get-ciminstance)
- [Microsoft Learn — Get-PhysicalDisk](https://learn.microsoft.com/en-us/powershell/module/storage/get-physicaldisk)
- [Microsoft Learn — Get-Disk](https://learn.microsoft.com/en-us/powershell/module/storage/get-disk)
- [Microsoft Learn — Get-Partition](https://learn.microsoft.com/en-us/powershell/module/storage/get-partition)
- [Microsoft Learn — Win32_PhysicalMemory](https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-physicalmemory)
- [Microsoft Learn — Win32_Processor](https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-processor)

**Privacy statement:** This file documents a general inspection methodology. It intentionally excludes the actual device information collected during the exercise.

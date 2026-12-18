# Friday — Device Manager and PCIe/NVMe Hardware Investigation

**Week:** 03  
**Date:** 2026-12-18  
**Status:** Completed  
**Goal:** Inspect Windows device relationships and trace an NVMe storage device through its Plug and Play parent hierarchy toward a PCI Express Root Port, using Device Manager and PowerShell.

> **Privacy scope:** This document records the investigation method, general device classes, commands, and technical findings. It intentionally excludes computer models, SSD models, hostnames, usernames, serial numbers, subsystem IDs, hardware instance IDs, and other machine-specific identifiers.

## 1. Investigation overview

The exercise used two complementary Windows tools:

- **Device Manager:** to view devices by connection and visually inspect the Plug and Play device hierarchy.
- **PowerShell PnP cmdlets:** to inspect device identifiers and parent-device relationships.

The goal was to understand how Windows represents relationships between a storage device, its NVMe controller, and the PCIe connection exposed by the platform.

## 2. Device Manager — Devices by connection

### Procedure

1. Open **Device Manager**.
2. Select **View → Devices by connection**.
3. Expand the computer and ACPI-related nodes.
4. Locate the PCI Express Root Complex and its downstream Root Ports.
5. Expand relevant Root Ports and inspect the child devices shown by Windows.

### Observations

The device tree exposed separate PCIe branches, including:
- A branch containing a wireless network adapter.
- A branch containing a Standard NVM Express Controller, with a disk device shown beneath it.

This visual inspection provided the initial hypothesis about the storage device's parent chain.

**Important:** Device Manager's tree represents the Windows Plug and Play device hierarchy. It is not a complete electrical schematic of the motherboard, nor does it by itself prove the negotiated PCIe generation, link width, lane allocation, or bandwidth.

## 3. Device Properties — instance ID and location information

In the disk device's **Properties → Details** tab, the following properties were inspected:

- **Device instance path:** a device identifier used by Windows Plug and Play to distinguish the device instance.
- **Location information:** a human-readable location description, where provided.
- **Location paths:** a property that may expose the device's location in the device tree.

The Location Paths property was not available as a populated value for the selected device in this investigation. This did not prevent us from continuing through the parent-device relationship.

A device instance ID identifies a particular device instance; it should not be confused with a physical slot number or a complete motherboard wiring map.

## 4. PowerShell — enumerate disk devices

Start by listing the disk devices Windows currently recognizes:

~~~powershell
Get-PnpDevice -Class DiskDrive |
    Format-Table FriendlyName, Class, Status, InstanceId -AutoSize
~~~

Select the target NVMe disk by using a distinctive fragment of its friendly name. Replace the placeholder with a name fragment from the system being investigated:

~~~powershell
$disk = Get-PnpDevice -Class DiskDrive |
    Where-Object {
        $_.FriendlyName -like '*<device-name-fragment>*'
    }

$disk | Format-List FriendlyName, Class, Status, InstanceId
~~~

Check that the filter returns the intended device before using its properties. If it returns no result or more than one result, refine the filter rather than selecting an arbitrary device.

## 5. Query the Location Paths property

The following command asks the PnP interface for the device's location paths:

~~~powershell
Get-PnpDeviceProperty -InstanceId $disk.InstanceId `
    -KeyName 'DEVPKEY_Device_LocationPaths' |
    Format-List KeyName, Type, Data
~~~

In this investigation, the property key was returned without a populated Data value for the selected disk. This is an observed limitation of the property on that device node in this environment; it is not proof that the disk is disconnected or faulty.

## 6. Trace the immediate parent device

The next step is to query the PnP parent property:

~~~powershell
$parentId = (Get-PnpDeviceProperty `
    -InstanceId $disk.InstanceId `
    -KeyName 'DEVPKEY_Device_Parent').Data

Get-PnpDevice -InstanceId $parentId |
    Format-List FriendlyName, Class, Status, InstanceId
~~~

The immediate parent resolved to a **Standard NVM Express Controller**, reported in the **SCSIAdapter** device class and with a healthy Plug and Play status.

The relationship can also be inspected in one step by retrieving the parent property and then querying the returned instance ID.

## 7. Trace the controller's parent

Use the parent instance ID obtained above to query the controller's own parent:

~~~powershell
$parentDevice = (Get-PnpDeviceProperty `
    -InstanceId $parentId `
    -KeyName 'DEVPKEY_Device_Parent').Data

Get-PnpDevice -InstanceId $parentDevice |
    Format-List FriendlyName, Class, Status, InstanceId
~~~

The returned parent matched a **PCI Express Root Port** previously visible in Device Manager's Devices by connection tree.

This cross-check connected the command-line PnP hierarchy with the graphical device tree.

## 8. Parent-chain model

The investigation established the following Windows device relationship:

~~~text
NVMe disk device
    └── Standard NVM Express Controller
            └── PCI Express Root Port
                    └── PCI Express Root Complex
~~~

The diagram is a simplified representation of the observed Plug and Play parent relationships. The exact number of intermediate nodes and the way devices are represented can vary by platform, firmware, driver, and Windows version.

## 9. Technical interpretation

### PCI Express (PCIe)
PCIe is the high-speed interconnect used by the platform to connect devices. A Root Port is a downstream-facing port in the PCIe hierarchy through which a PCIe device or bridge can be connected.

### NVMe
NVMe is a storage protocol designed for non-volatile memory devices and commonly carried over PCIe. It defines how the operating system and storage controller exchange commands and data.

### Standard NVM Express Controller
Windows represents the NVMe controller as a PnP device. A storage disk device is exposed to the operating system through the storage stack and appears as a child in the Windows device hierarchy.

### Important distinction
- **PCIe:** interconnect / transport.
- **NVMe:** storage command protocol.
- **NVMe controller:** device/controller endpoint that processes NVMe commands.
- **Disk device:** the storage device exposed to Windows through the storage stack.

Device Manager's parent-child relationship is a Windows device-model relationship. It should not be interpreted as a complete physical block diagram of every component inside the SSD.

## 10. What this investigation does not establish

The investigation did not measure or prove:
- PCIe link generation (for example, Gen 3 or Gen 4).
- Negotiated PCIe lane width (for example, x1, x2, or x4).
- Actual throughput or latency under load.
- SSD health or remaining endurance.
- The complete physical trace routing on the motherboard.

Those questions require other appropriate diagnostic sources, controller/drive information, manufacturer specifications, or dedicated tests.

## 11. Self-assessment

- [x] Switch Device Manager to **Devices by connection**.
- [x] Expand the ACPI and PCI Express hierarchy.
- [x] Identify the PCI Express Root Complex and downstream Root Ports.
- [x] Recognize a network adapter and NVMe controller in separate device branches.
- [x] Inspect a disk device's Device instance path and location-related properties.
- [x] Enumerate disk devices with Get-PnpDevice -Class DiskDrive.
- [x] Query a device property with Get-PnpDeviceProperty.
- [x] Retrieve the immediate parent using DEVPKEY_Device_Parent.
- [x] Resolve the parent device with Get-PnpDevice -InstanceId.
- [x] Trace the NVMe controller's parent to a PCI Express Root Port.
- [x] Cross-check the PowerShell result against Device Manager.
- [x] Distinguish the Windows PnP device tree from the physical motherboard layout.

## 12. Reflection

- What is the difference between a device instance ID and a device's parent instance ID?
- Why can the Location Paths property be absent or unpopulated for a particular device node?
- Why is the PnP parent-child hierarchy not identical to a full electrical schematic?
- Which additional information would be required to determine PCIe generation and negotiated lane width?
- How do PCIe, NVMe, the NVMe controller, and the disk device differ?

**Safety:** This was a read-only investigation. No devices, drivers, firmware settings, or storage partitions were modified.

# Practical 14 — Virtualization: Creating and Using an Ubuntu Virtual Machine in Oracle VirtualBox

## Objective
Understand virtualization by creating an Ubuntu VM in VirtualBox and performing basic Linux operations inside it.

## Requirements
Computer with 4 GB RAM or more, Oracle VirtualBox, Ubuntu ISO and an Internet connection.

## Theory
Virtualization lets one physical computer run several virtual computers (VMs), each with its own OS, CPU share, RAM, storage and network.

`Physical computer → VirtualBox → Virtual machine → Ubuntu Linux`

## Procedure
1. Install and open Oracle VirtualBox.
2. **New** → name `Ubuntu-Lab`, type **Linux**, version **Ubuntu (64-bit)**.
3. Allocate about **2048 MB** RAM.
4. Create a virtual hard disk: **VDI**, **dynamically allocated**, about **20 GB**.
5. Start the VM, select the Ubuntu ISO, follow the installer (username, password) and finish the installation.
6. Open the Ubuntu terminal and run the commands in `vm_lab_commands.sh`.

## Files
- `vm_lab_commands.sh` — commands executed inside the VM.

## Observation
| Activity | Observation |
|---|---|
| Virtualization software | Oracle VirtualBox |
| VM name | Ubuntu-Lab |
| Guest OS | Ubuntu Linux |
| RAM / disk | 2 GB / 20 GB |
| Directory / file created | `lab` / `test.txt` containing `Virtualization Lab` |

## Result
An Ubuntu virtual machine was created with VirtualBox and used for Linux operations, demonstrating virtualization.

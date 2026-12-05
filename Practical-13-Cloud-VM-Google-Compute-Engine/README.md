# Practical 13 — Create and Configure a Cloud-Based Virtual Machine (Google Compute Engine) and Perform Basic Linux Operations

## Objective
Create an Ubuntu virtual machine in Google Cloud Compute Engine, connect to it and perform basic Linux operations.

## Theory
A virtual machine (VM) is a software-based computer. A cloud-based VM is hosted on a cloud platform and managed through the Internet.

## Procedure
1. Open Google Cloud Console and sign in.
2. Go to **Navigation menu → Compute Engine → VM instances → Create instance**.
3. Configure the VM:

| Parameter | Value |
|---|---|
| VM name | `cloud-lab-vm` |
| Operating system | Ubuntu Linux |
| Machine type | Small / basic configuration |
| Boot disk | Ubuntu |
| Network | Default |

4. Click **Create**. When the VM is running, click **SSH**; a browser terminal opens.
5. Run the commands from `vm_operations.sh`:

| Operation | Command |
|---|---|
| Current directory | `pwd` |
| List files | `ls` |
| Create a directory | `mkdir cloudlab` |
| Enter the directory | `cd cloudlab` |
| Create a file | `echo "Cloud Computing Lab" > test.txt` |
| Display the file | `cat test.txt` |
| Current user | `whoami` |
| Memory | `free -h` |
| Disk space | `df -h` |
| Linux version | `uname -a` |

6. **Stop or delete the VM** after the practical to avoid charges.

## Files
- `vm_operations.sh` — the commands above as a script.

## Result
A cloud-based Ubuntu VM was created and accessed, and basic Linux operations (files, memory, disk and system information) were performed on it.

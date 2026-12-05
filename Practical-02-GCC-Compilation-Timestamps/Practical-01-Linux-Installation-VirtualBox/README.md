# Practical 1 — Installation, Configuration & Customisation of Linux on VirtualBox

## Objective
Install Ubuntu Linux inside Oracle VirtualBox and perform basic post-installation configuration and customisation.

## Requirements
- Computer with at least 4 GB RAM and 25 GB free disk space
- Oracle VirtualBox
- Ubuntu Desktop ISO image
- Internet connection

## Steps
1. Install Oracle VirtualBox and open it.
2. Click **New** and enter the VM name (for example `Ubuntu-Lab`). Select **Type: Linux** and **Version: Ubuntu (64-bit)**.
3. Allocate memory (2048 MB or more) and CPUs (2 or more).
4. Create a virtual hard disk: **VDI**, **Dynamically allocated**, 20-25 GB.
5. Open **Settings → Storage**, attach the Ubuntu ISO to the optical drive and start the VM.
6. Follow the Ubuntu installer: language, keyboard layout, "Erase disk and install Ubuntu" (inside the virtual disk only), time zone, username and password.
7. Restart the VM when installation finishes and remove the ISO when asked.
8. Run the post-installation commands in `post_install.sh`.
9. Customise: **Settings → Appearance** (theme, dock position, wallpaper), **Devices → Insert Guest Additions CD image** (shared clipboard, screen resize), **Devices → Shared Folders** (optional).

## Files
- `post_install.sh` — updates the system, installs the build tools used in later practicals and prints system information.

## How to run
```bash
chmod +x post_install.sh
./post_install.sh
```

## Result
Ubuntu Linux is installed and configured on a VirtualBox virtual machine and is ready for the remaining practicals.

#!/bin/bash
# Post-installation configuration for a fresh Ubuntu VM (needs sudo and Internet)
set -e

echo "== 1. Update package list and upgrade installed packages =="
sudo apt update
sudo apt upgrade -y

echo "== 2. Install development tools (gcc, g++, make) and Git =="
sudo apt install -y build-essential git

echo "== 3. System information =="
lsb_release -a
uname -r
gcc --version | head -n 1
git --version
echo "User : $(whoami)"
echo "Host : $(hostname)"

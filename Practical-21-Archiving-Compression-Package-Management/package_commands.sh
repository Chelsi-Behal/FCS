#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
run 'apt --version'
run 'dpkg --version | head -n 1'
run 'dpkg -l | head -n 8'
run 'dpkg -s bash | head -n 6'
run 'dpkg -L coreutils | head -n 5'
run 'apt list --installed 2>/dev/null | head -n 5'
run 'apt show curl 2>/dev/null | head -n 6 || echo "package index not available"'

# Run these manually (need sudo and Internet):
#   sudo apt update                 # refresh package list
#   sudo apt install tree -y        # install a package
#   tree --version
#   sudo apt remove tree -y         # remove it
#   sudo apt autoremove -y          # remove unused dependencies
#   sudo dpkg -i package.deb        # install a local .deb file

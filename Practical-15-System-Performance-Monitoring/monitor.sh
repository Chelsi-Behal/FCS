#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
run 'top -b -n 1 | head -n 15'
if command -v htop >/dev/null 2>&1; then
    run 'htop --version'
else
    echo "htop is not installed (sudo apt install htop)"; echo
fi
run 'vmstat 1 3'
if command -v iostat >/dev/null 2>&1; then
    run 'iostat'
else
    echo "iostat is not installed (sudo apt install sysstat)"; echo
fi
run 'free -h'

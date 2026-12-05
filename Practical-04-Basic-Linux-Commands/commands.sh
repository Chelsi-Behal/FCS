#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

echo "===== 1. Navigation ====="
run 'pwd'
run 'mkdir -p linux_lab/docs'
run 'cd linux_lab && pwd'
run 'ls -l'
run 'ls -la docs'

echo "===== 2. File creation and manipulation ====="
run 'echo "Line 1: Linux system administration" > sample.txt'
run 'echo "Line 2: Command line interface" >> sample.txt'
run 'cp -v sample.txt docs/sample_backup.txt'
run 'mv -v sample.txt primary.txt'
run 'ls -R'

echo "===== 3. Viewing file contents ====="
run 'cat primary.txt'
run 'cat -n primary.txt'
run 'head -n 3 /etc/passwd'
# less /etc/passwd      <-- interactive, run manually (q to quit)

echo "===== 4. Information commands ====="
run 'whereis ls'
run 'whatis cat 2>/dev/null || echo "whatis: manual database not available on this system"'

echo "===== 5. Cleanup (rm) ====="
run 'rm -v docs/sample_backup.txt'
run 'rm -r -v ../linux_lab/docs'
run 'ls'

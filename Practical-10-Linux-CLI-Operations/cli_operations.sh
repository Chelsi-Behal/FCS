#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

echo "===== 1. Structure ====="
run 'mkdir -p cli_lab/notes cli_lab/data'
cd cli_lab
run 'touch notes/day1.txt notes/day2.txt data/dataset1.csv'
run 'ls -R'

echo "===== 2. Copy / move / rename ====="
run 'echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt'
run 'echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt'
run 'cp notes/day1.txt notes/day1_backup.txt'
run 'mv notes/day1_backup.txt data/'
run 'mv notes/day2.txt notes/day2_archived.txt'
run 'ls -l notes data'

echo "===== 3. Viewing ====="
run 'cat notes/day1.txt'
run 'cat -n notes/day1.txt notes/day2_archived.txt'
run 'head -n 5 /etc/passwd'
run 'tail -n 5 /etc/passwd'
# less /etc/services        <-- interactive, run manually (q to quit)

echo "===== 4. Help ====="
run 'cp --help | head -n 6'
run 'mkdir --help | head -n 5'

echo "===== 5. Safe removal ====="
run 'yes | rm -i data/day1_backup.txt data/dataset1.csv'
run 'rmdir data'
run 'ls'

#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

echo "===== User identity ====="
run 'whoami'
run 'id'
run 'id -u'
run 'id -g'
run 'id -un'
run 'who -H'
run 'tty || true'

echo "===== System information ====="
run 'uname -a'
run 'uname -s'
run 'uname -r'
run 'uname -m'
run 'hostname'
run 'uptime'
run 'uptime -p'
run 'uptime -s'
run 'free -h'

echo "===== Date and calendar ====="
run 'date'
run 'date +"%Y-%m-%d %H:%M:%S"'
run 'cal 2>/dev/null || echo "cal not installed: sudo apt install ncal"'

echo "===== Help ====="
run 'help -d cd'
run 'man -f ls 2>/dev/null || echo "man database not available: run man ls manually"'

# su, sudo, history, clear and reboot are interactive/system commands - run them manually.

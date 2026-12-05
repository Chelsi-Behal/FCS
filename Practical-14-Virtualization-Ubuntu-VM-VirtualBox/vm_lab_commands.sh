#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'pwd'
run 'ls'
run 'mkdir lab'
run 'cd lab && pwd'
run 'echo "Virtualization Lab" > test.txt'
run 'cat test.txt'
run 'uname -a'
run 'free -h'

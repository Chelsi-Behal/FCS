#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'pwd'
run 'ls'
run 'mkdir cloudlab'
run 'cd cloudlab && pwd'
run 'echo "Cloud Computing Lab" > test.txt'
run 'cat test.txt'
run 'whoami'
run 'free -h'
run 'df -h /'
run 'uname -a'

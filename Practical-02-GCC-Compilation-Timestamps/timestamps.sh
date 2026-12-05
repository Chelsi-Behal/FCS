#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'echo "Hello Everyone, This is Operating System Practical" > File2.txt'
run 'stat File2.txt'
run 'touch -a -t 200010192015.16 File2.txt'
run 'stat File2.txt'
run 'touch -m -t 202210181920.10 File2.txt'
run 'stat File2.txt'
run 'ls -l --time=atime File2.txt'
run 'ls -l File2.txt'

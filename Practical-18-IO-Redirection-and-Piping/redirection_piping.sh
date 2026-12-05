#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

echo "===== Output redirection (> and >>) ====="
run 'echo "First line" > out.txt'
run 'echo "Second line" >> out.txt'
run 'cat out.txt'
run 'ls /etc | head -n 5 > list.txt && cat list.txt'

echo "===== Input redirection (<) ====="
run 'wc -l < out.txt'
run 'sort < out.txt'

echo "===== Error redirection (2>) ====="
run 'ls /no_such_folder 2> error.txt; cat error.txt'
run 'ls /no_such_folder 2>/dev/null; echo "error hidden, exit status $?"'
run 'ls out.txt /no_such_folder > both.txt 2>&1; cat both.txt'

echo "===== Piping (|) ====="
run 'cat /etc/passwd | head -n 3'
run 'cat /etc/passwd | cut -d: -f1 | sort | head -n 5'
run 'ls /etc | wc -l'
run 'ps aux | grep bash | grep -v grep | wc -l'
run 'echo "Saved and shown" | tee tee_out.txt'
run 'cat tee_out.txt'

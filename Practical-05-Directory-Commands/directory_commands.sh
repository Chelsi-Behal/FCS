#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'pwd'
run 'mkdir -p real_dir'
run 'ln -s "$PWD/real_dir" link_dir'
run '(cd link_dir && pwd -L && pwd -P)'
run 'mkdir -pm 755 app/build/logs/2026'
run 'ls -ld app/build/logs/2026'
run 'mkdir -v demo1'
run 'ls -R app'
run 'mkdir -p grandparent/parent/nested'
run 'rmdir -pv grandparent/parent/nested'
run 'rmdir app 2>&1 || true'
run 'rmdir --ignore-fail-on-non-empty app'
run 'rmdir demo1'
run 'ls'

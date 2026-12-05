#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'touch report.txt && mkdir shared'
run 'ls -l'
echo "===== chmod numeric ====="
run 'chmod 755 report.txt && ls -l report.txt'
run 'chmod 644 report.txt && ls -l report.txt'
echo "===== chmod symbolic ====="
run 'chmod u+x report.txt && ls -l report.txt'
run 'chmod go-r report.txt && ls -l report.txt'
run 'chmod a+r,a-x report.txt && ls -l report.txt'
run 'chmod -R 750 shared && ls -ld shared'
echo "===== chgrp (own group) ====="
run 'chgrp "$(id -gn)" report.txt && ls -l report.txt'
# chown needs root:  sudo chown newuser:newgroup report.txt
echo "===== umask ====="
run 'umask'
run '(umask 022; touch file_022; mkdir dir_022; ls -ld file_022 dir_022)'
run '(umask 077; touch file_077; mkdir dir_077; ls -ld file_077 dir_077)'

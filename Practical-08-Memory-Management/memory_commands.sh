#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
run 'free -h'
run 'free -m'
run 'free -t'
run 'vmstat'
run 'vmstat 1 3'
run 'vmstat -s | head -n 8'

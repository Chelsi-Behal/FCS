#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

run 'mkdir -p project/src project/docs'
run 'echo "int main(){return 0;}" > project/src/main.c'
run 'echo "Project documentation" > project/docs/readme.txt'
run 'ls -R project'

echo "===== tar ====="
run 'tar -cvf project.tar project/'
run 'tar -tvf project.tar'
run 'tar -czvf project.tar.gz project/'
run 'ls -lh project.tar project.tar.gz'
run 'mkdir extract_tar && tar -xzvf project.tar.gz -C extract_tar'

echo "===== gzip / gunzip ====="
run 'seq 1 2000 > numbers.txt && ls -l numbers.txt'
run 'gzip numbers.txt && ls -l numbers.txt.gz'
run 'gunzip numbers.txt.gz && ls -l numbers.txt'

echo "===== zip / unzip ====="
if command -v zip >/dev/null 2>&1; then
    run 'zip -r project.zip project/'
    run 'unzip -l project.zip'
    run 'mkdir extract_zip && unzip project.zip -d extract_zip'
else
    echo "zip/unzip not installed: sudo apt install zip unzip"
fi

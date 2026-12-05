#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

export GIT_CONFIG_GLOBAL=/dev/null   # ignore global config for this demo
run 'git --version'
run 'mkdir git_demo && cd git_demo && git init -b main'
git config user.name "Demo Student"
git config user.email "student@example.com"
run 'echo "# Git Fundamentals Demo" > README.md'
run 'echo "console.log(\"Hello Git\");" > app.js'
run 'git status'
run 'git add README.md'
run 'git status'
run 'git add .'
run 'git commit -m "Initial commit: Add README.md and app.js"'
run 'git status'
run 'echo "This lab covers basic Git operations." >> README.md'
run 'git diff'
run 'git add README.md'
run 'git commit -m "docs: Update README with lab summary"'
run 'git log'
run 'git log --oneline'
run 'git log --stat'

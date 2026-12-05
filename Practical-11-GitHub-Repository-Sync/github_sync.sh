#!/bin/bash
# Helper: print each command like a terminal prompt, then execute it
run() { echo "\$ $1"; eval "$1"; echo; }
WORKDIR=$(mktemp -d)
cd "$WORKDIR" || exit 1
trap 'rm -rf "$WORKDIR"' EXIT

export GIT_CONFIG_GLOBAL=/dev/null
REMOTE="$1"
if [ -z "$REMOTE" ]; then
    git init --bare -b main "$WORKDIR/remote/github-sync-demo.git" >/dev/null
    REMOTE="$WORKDIR/remote/github-sync-demo.git"
    echo "(No URL given - using local bare repository as the remote: $REMOTE)"
    echo
fi

run 'mkdir github-sync-demo && cd github-sync-demo && git init -b main'
git config user.name "Demo Student"; git config user.email "student@example.com"
run 'echo "# GitHub Synchronization Lab" > README.md'
run 'echo "console.log(\"Sync complete!\");" > index.js'
run 'git add .'
run 'git commit -m "feat: Initial project setup"'
run "git remote add origin $REMOTE"
run 'git remote -v'
run 'git push -u origin main'

cd "$WORKDIR"
run "git clone $REMOTE cloned_project"
cd cloned_project
git config user.name "Demo Student"; git config user.email "student@example.com"
run 'git log --oneline'
run 'echo "New line added from secondary environment." >> README.md'
run 'git add README.md'
run 'git commit -m "docs: Update README from secondary workspace"'
run 'git push'

cd "$WORKDIR/github-sync-demo"
run 'git fetch origin'
run 'git status'
run 'git pull origin main'
run 'cat README.md'
run 'git log --oneline'

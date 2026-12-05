# Practical 9 — Version Control and Fundamental Git Operations

## Objective
Understand version control and perform basic Git operations: `init`, `status`, `add`, `commit`, `diff` and `log`.

## Installation and one-time setup
```bash
sudo apt update
sudo apt install git -y
git --version
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
git config --list
```

## Files
- `git_basics.sh` — creates a demo repository in a temporary folder and runs the commands below (it sets the user name locally, so your global Git settings are not changed).

## Commands
| Command | Purpose |
|---|---|
| `git init` | create a new repository |
| `git status` | show working-directory and staging-area state |
| `git add <file>` / `git add .` | stage changes |
| `git commit -m "msg"` | save a snapshot |
| `git diff` | show unstaged changes line by line |
| `git log`, `git log --oneline`, `git log --stat` | view history |

## How to run
```bash
chmod +x git_basics.sh
./git_basics.sh
```

## Result
A Git repository was created, files were staged and committed, changes were compared with `git diff` and the commit history was viewed with `git log`.

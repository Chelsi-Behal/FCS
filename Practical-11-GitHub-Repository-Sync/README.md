# Practical 11 — Create and Manage a GitHub Repository and Synchronise Local and Remote Repositories

## Objective
Create a repository on GitHub and synchronise it with a local repository using `remote`, `push`, `clone`, `fetch` and `pull`.

## Prerequisites
1. Git installed on the local machine.
2. A GitHub account (github.com).
3. Authentication: an SSH key or a **Personal Access Token (PAT)** for HTTPS (`git push` asks for the username and the token as password).

## Part A — Create the remote repository on GitHub
1. Log in to GitHub, click **+ → New repository**.
2. Repository name: `github-sync-demo`; choose Public or Private.
3. **Do not** add a README, `.gitignore` or licence (keep the repository empty).
4. Click **Create repository** and copy the HTTPS/SSH URL, e.g. `https://github.com/<username>/github-sync-demo.git`.

## Part B — Local repository and push
```bash
mkdir ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/<username>/github-sync-demo.git
git remote -v
git push -u origin main
```

## Part C — Clone, change and pull
```bash
cd ~
git clone https://github.com/<username>/github-sync-demo.git cloned_project
cd cloned_project
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

cd ~/github-sync-demo
git fetch origin        # download only
git pull origin main    # fetch + merge
cat README.md
git log --oneline
```

## Files
- `github_sync.sh` — runs Parts B and C. Without an argument it uses a **local bare repository** as the remote, so it can be tested without Internet. To use your real GitHub repository run:
  ```bash
  ./github_sync.sh https://github.com/<username>/github-sync-demo.git
  ```

## Command summary
| Command | Purpose |
|---|---|
| `git remote add <name> <url>` | link a remote repository (usually `origin`) |
| `git remote -v` | list remotes |
| `git push -u origin main` | upload commits and set upstream |
| `git clone <url> [dir]` | download a full repository |
| `git fetch origin` | download updates without merging |
| `git pull origin main` | fetch and merge |

## Result
The local repository was linked to a remote repository, changes were pushed from one workspace and pulled into another.

# Practical 5 — Directory-Oriented Commands: cd, pwd, mkdir, rmdir and their Options

## Objective
Create, navigate and remove directories using `pwd`, `cd`, `mkdir` and `rmdir` with their options.

## Files
- `directory_commands.sh` — demonstration script (works inside a temporary folder).

## How to run
```bash
chmod +x directory_commands.sh
./directory_commands.sh
```

## Option reference
- `pwd -L` logical path (symbolic links kept), `pwd -P` physical path (links resolved)
- `cd`, `cd ~`, `cd ..`, `cd -`, `cd /`
- `mkdir -p` create parent directories, `-m` set permissions, `-v` verbose
- `rmdir -p` remove directory and empty parents, `-v` verbose, `--ignore-fail-on-non-empty`

## Result
Directories were created, navigated and removed successfully using the directory-oriented commands.

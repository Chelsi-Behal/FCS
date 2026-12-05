# Practical 4 — Basic Commands of Linux OS: Navigation, File Manipulation, Viewing, whereis, whatis

## Objective
Practise navigation (`ls`, `cd`), file manipulation (`cp`, `mv`, `rm`), file viewing (`cat`, `less`) and information commands (`whereis`, `whatis`) with their common options.

## Files
- `commands.sh` — runs all commands inside a temporary folder and prints each command with its output.

## How to run
```bash
chmod +x commands.sh
./commands.sh
```
`less` is interactive (press `q` to quit), so run `less /etc/passwd` manually in the terminal.

## Option reference
| Command | Common options |
|---|---|
| `ls` | `-l` long, `-a` hidden, `-h` human-readable, `-R` recursive, `-t` by time |
| `cd` | `cd ~` home, `cd ..` parent, `cd -` previous, `cd /` root |
| `cp` | `-r` recursive, `-i` ask, `-v` verbose, `-u` update |
| `mv` | `-i` ask, `-f` force, `-v` verbose, `-n` no overwrite |
| `rm` | `-r` recursive, `-f` force, `-i` ask, `-d` empty dirs |
| `cat` | `-n` number lines, `-b` number non-empty, `-E` show `$` at end |
| `whereis` | `-b` binary, `-m` manual, `-s` source |
| `whatis` | `-w` wildcard, `-r` regex |

## Result
Navigation, file manipulation, viewing and information commands were executed successfully.

# Practical 17 — Text Processing and Pattern Searching Utilities (grep, wc, sort, uniq, cut, awk, sed)

## Objective
Search and process text files using the standard Linux text utilities.

## Files
- `employees.csv` — sample data (id, name, department, salary)
- `text_processing.sh` — runs all examples on `employees.csv`

## Commands
| Command | Purpose | Example |
|---|---|---|
| `grep` | search a pattern (`-i` ignore case, `-n` line numbers, `-c` count, `-v` invert) | `grep CSE employees.csv` |
| `wc` | count lines/words/characters (`-l`, `-w`, `-c`) | `wc -l employees.csv` |
| `sort` | sort lines (`-n` numeric, `-r` reverse, `-t, -k` field) | `sort -t, -k4 -n employees.csv` |
| `uniq` | remove adjacent duplicates (`-c` count) — use after `sort` | `sort file \| uniq -c` |
| `cut` | extract columns (`-d` delimiter, `-f` field) | `cut -d, -f2,4 employees.csv` |
| `awk` | field-based processing | `awk -F, '$4>50000 {print $2}' employees.csv` |
| `sed` | stream editor, substitute/delete | `sed 's/CSE/Computer Science/' employees.csv` |

## How to run
```bash
chmod +x text_processing.sh
./text_processing.sh
```

## Result
Text was searched, counted, sorted, filtered and edited using grep, wc, sort, uniq, cut, awk and sed.

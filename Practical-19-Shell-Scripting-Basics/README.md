# Practical 19 — Basics of Shell Scripting: Variables, User Input, Conditional Statements and Loops

## Objective
Write simple Bash scripts that use variables, read user input, make decisions with `if-else` and repeat actions with `for` and `while` loops.

## Files
| File | Topic |
|---|---|
| `variables.sh` | variables, command substitution, arithmetic |
| `user_input.sh` | `read` to take input from the user |
| `conditions.sh` | `if / elif / else` (number check, file check) |
| `loops.sh` | `for` and `while` loops |

## How to run
```bash
chmod +x *.sh
./variables.sh
./user_input.sh
./conditions.sh 15
./loops.sh
```

## Concepts
- Assign variables without spaces: `name="Linux"`; use them with `$name`.
- `$(command)` stores the output of a command; `$((a + b))` does arithmetic.
- `read -p "prompt" var` reads input; positional arguments are `$1`, `$2`, ...
- Test operators: `-eq -ne -gt -lt -ge -le` (numbers), `=` `!=` (strings), `-f` `-d` (files).
- Every script starts with `#!/bin/bash`.

## Result
Shell scripts using variables, input, conditions and loops were written and executed successfully.

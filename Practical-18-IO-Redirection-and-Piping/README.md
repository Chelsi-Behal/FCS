# Practical 18 — Input/Output Redirection (>, >>, <, 2>) and Piping (|) in Linux Shell

## Objective
Control where command input and output go using redirection operators and connect commands using pipes.

## Theory
Every process has three standard streams: **stdin (0)**, **stdout (1)** and **stderr (2)**.

| Operator | Meaning |
|---|---|
| `>` | send stdout to a file (overwrite) |
| `>>` | append stdout to a file |
| `<` | take stdin from a file |
| `2>` | send stderr (errors) to a file |
| `2>&1` or `&>` | send stderr and stdout to the same place |
| `\|` | pipe: stdout of one command becomes stdin of the next |
| `tee` | write to a file and to the screen |

## Files
- `redirection_piping.sh` — demonstrates every operator.

## How to run
```bash
chmod +x redirection_piping.sh
./redirection_piping.sh
```

## Result
Input, output and error streams were redirected and commands were combined using pipes.

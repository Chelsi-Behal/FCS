# Practical 3 — Automating Program Execution using Makefile in Linux

## Objective
Use `make` and a Makefile to compile a multi-file C program automatically and rebuild only the files that changed.

## Files
- `calc.h` — function declarations
- `add.c`, `sub.c`, `mul.c` — functions
- `main.c` — main program
- `Makefile` — build rules (targets: `calc`, `run`, `clean`)

## Steps
```bash
make          # compile all .c files and link into ./calc
make run      # run the program
touch add.c   # modify one file
make          # only add.c is recompiled
make clean    # delete object files and executable
```

## Makefile concepts
- **Target** — what to build (`calc`)
- **Dependency** — files the target needs (`main.o add.o ...`)
- **Rule/recipe** — command that builds the target (must start with a TAB)
- `$@` = target name, `$<` = first dependency, `.PHONY` = targets that are not files

## Expected output of `make run`
```
Numbers: 12 and 4
Sum        = 16
Difference = 8
Product    = 48
```

## Result
The program was built using a Makefile; only modified files are recompiled by `make`.

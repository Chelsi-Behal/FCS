# Practical 2 — Introduction to GCC Compiler: Basics, Compilation, Execution & Time Stamping

## Objective
Install/verify the GCC compiler, compile and execute a C program, and study file timestamps (access, modify, change) using `stat` and `touch`.

## Files
- `hello.c` — first C program
- `timestamps.sh` — demonstrates `stat` and `touch -a / -m -t`

## Part A — Compile and execute
```bash
gcc --version          # verify GCC
gcc hello.c            # produces a.out
ls
./a.out                # run
gcc hello.c -o hello   # named output file
./hello
```
Expected output:
```
Hello Everyone, This is Operating System Practical
```

## Part B — Time stamping
A Linux file has three timestamps:
1. **Access (atime)** — last time the file was read
2. **Modify (mtime)** — last time the content changed
3. **Change (ctime)** — last time the metadata (permissions, owner) changed

```bash
chmod +x timestamps.sh
./timestamps.sh
```
`touch -a -t YYYYMMDDhhmm.ss file` sets the access time and `touch -m -t ...` sets the modification time.

## Result
The C program was compiled with GCC and executed successfully, and file timestamps were displayed and modified.

# Practical 7 — Process Creation and Management using fork(), exec() and wait()

## Objective
Write C programs that create and manage processes with the system calls `fork()`, `exec()` and `wait()`, and study the parent-child relationship and process life cycle.

## Files
| File | Purpose |
|---|---|
| `fork_demo.c` | creates a child process and prints PID/PPID of both |
| `exec_demo.c` | child replaces itself with `ls -l` using `execlp()` |
| `wait_demo.c` | parent waits for the child and reads its exit status |

## Compile and run
```bash
gcc -Wall fork_demo.c -o fork_demo && ./fork_demo
gcc -Wall exec_demo.c -o exec_demo && ./exec_demo
gcc -Wall wait_demo.c -o wait_demo && ./wait_demo
```

## Concepts
- `fork()` returns **0 in the child**, the **child's PID in the parent** and **-1 on failure**.
- `exec*()` replaces the current process image with a new program; it returns only on error.
- `wait()` blocks the parent until a child terminates; `WIFEXITED()` and `WEXITSTATUS()` read the exit code.

## Sample output of `wait_demo`
```
[PARENT] Waiting for child (PID: 887) to complete...
[CHILD] Working... sleeping for 2 seconds.
[CHILD] Exiting with status code 42.
[PARENT] Child PID 887 finished normally with exit code: 42
```
(PIDs differ on every run.)

## Result
Child processes were created, replaced and synchronised with their parent using fork(), exec() and wait().

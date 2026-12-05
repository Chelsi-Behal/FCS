# Practical 8 — Linux Memory Management Commands and Memory Allocation System Calls

## Objective
Study how Linux manages memory using `free`, `vmstat` and the allocation calls `sbrk()`, `malloc()` and `mmap()`, and observe virtual vs physical memory of a running process.

## Files
| File | Purpose |
|---|---|
| `memory_commands.sh` | runs `free` and `vmstat` |
| `sbrk_demo.c` | moves the program break (heap end) with `sbrk()` |
| `malloc_demo.c` | shows small `malloc` (heap/brk) vs large `malloc` (mmap) |
| `mmap_demo.c` | maps an anonymous memory region with `mmap()` |
| `mem_map.c` | allocates 100 MB and shows VIRT vs RSS using `ps`/`pmap` |

## Commands
```bash
chmod +x memory_commands.sh && ./memory_commands.sh
gcc -Wall sbrk_demo.c   -o sbrk_demo   && ./sbrk_demo
gcc -Wall malloc_demo.c -o malloc_demo && ./malloc_demo
gcc -Wall mmap_demo.c   -o mmap_demo   && ./mmap_demo
gcc -Wall mem_map.c     -o mem_map     && ./mem_map      # terminal 1
ps -o pid,vsz,rss,comm -p <PID>                          # terminal 2
pmap -x <PID>
grep -E 'heap|stack' /proc/<PID>/maps
```

## Key points
- `free -h`: total, used, free, shared, buff/cache, available memory.
- `vmstat 1 5`: processes, memory, swap, I/O, system and CPU statistics every second.
- `brk()/sbrk()` move the end of the heap; `malloc()` uses it for small requests (below about 128 KB).
- `mmap()` maps new pages directly; `malloc()` uses it for large requests and `free()` returns them immediately.
- **Demand paging:** after `malloc(100 MB)` the **VSZ** grows at once but **RSS** grows only after the memory is written (`memset`).

## Result
Memory usage was inspected with `free` and `vmstat`, and heap growth, malloc thresholds and demand paging were demonstrated with C programs.

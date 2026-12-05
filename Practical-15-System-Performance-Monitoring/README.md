# Practical 15 — Analyse Computer System Performance using Linux Monitoring Commands

## Objective
Monitor CPU utilisation, memory usage, disk activity and running processes using `top`, `htop`, `vmstat`, `iostat` and `free`.

## Theory
| Command | Purpose |
|---|---|
| `top` | running processes with CPU and memory usage (press `q` to exit) |
| `htop` | interactive process viewer (press `F10` to exit) |
| `vmstat` | processes, memory, swap, I/O, system and CPU activity |
| `iostat` | CPU and disk I/O statistics (package `sysstat`) |
| `free -h` | memory and swap usage |

## Installation (if a command is missing)
```bash
sudo apt update
sudo apt install htop sysstat -y
```

## Files
- `monitor.sh` — runs one-time snapshots of all five tools (`top` in batch mode); missing tools are reported instead of failing.

## Interactive use
```bash
top            # q to quit
htop           # F10 to quit
vmstat 2       # every 2 seconds, Ctrl+C to stop
iostat 2       # every 2 seconds, Ctrl+C to stop
free -h
```

## Observation table (fill with your own readings)
| Command | Parameter monitored | Observation |
|---|---|---|
| top | CPU and processes | |
| htop | CPU, memory, processes | |
| vmstat | CPU and memory | |
| iostat | disk activity | |
| free -h | memory and swap | |

## Result
System performance was analysed using the Linux monitoring commands.

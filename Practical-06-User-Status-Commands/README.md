# Practical 6 — Basic and User Status Commands

## Objective
Execute the basic and user-status commands: `su`, `sudo`, `man`, `help`, `history`, `who`, `whoami`, `id`, `uname`, `uptime`, `free`, `tty`, `cal`, `date`, `hostname`, `reboot`, `clear`.

## Files
- `status_commands.sh` — runs the safe, non-interactive commands.

## Commands that must be run manually
| Command | Purpose |
|---|---|
| `su - username` | switch to another user (asks that user's password) |
| `sudo command` / `sudo -l` | run a command as root / list allowed commands |
| `man ls` | open the manual page (press `q` to quit) |
| `history` / `history 10` | show previously used commands |
| `clear` | clear the terminal screen |
| `reboot` | restart the system (**do not run inside scripts**) |

## How to run
```bash
chmod +x status_commands.sh
./status_commands.sh
```

## Result
The user, system and session status commands were executed and their output observed.

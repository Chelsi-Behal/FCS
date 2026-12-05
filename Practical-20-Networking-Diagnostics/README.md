# Practical 20 — Networking and Connectivity Diagnostics Commands (ping, ip, ss, netstat, curl, wget, ssh)

## Objective
Check network configuration and connectivity and transfer data using the standard Linux networking tools.

## Commands
| Command | Purpose | Example |
|---|---|---|
| `ping` | test reachability (`-c` count) | `ping -c 4 google.com` |
| `ip` | show/configure interfaces, addresses, routes | `ip addr show`, `ip route`, `ip link` |
| `ss` | list sockets and listening ports (modern `netstat`) | `ss -tuln` |
| `netstat` | network connections (package `net-tools`) | `netstat -tuln` |
| `curl` | transfer data / fetch HTTP headers | `curl -I https://example.com` |
| `wget` | download files | `wget https://example.com/index.html` |
| `ssh` | secure remote login | `ssh user@host` |

`ss`/`netstat` options: `-t` TCP, `-u` UDP, `-l` listening, `-n` numeric, `-p` process.

## Installation (if missing)
```bash
sudo apt install net-tools curl wget openssh-client iproute2 iputils-ping -y
```

## Files
- `network_diagnostics.sh` — runs the commands. Internet-dependent commands report failure cleanly when there is no connection.

## How to run
```bash
chmod +x network_diagnostics.sh
./network_diagnostics.sh
```

## Result
Network interfaces, routes, ports and connectivity were checked, and data was fetched using ping, ip, ss, netstat, curl, wget and ssh.

#!/bin/bash
# Networking diagnostics (Internet needed for ping/curl/wget)
run() { echo "\$ $1"; eval "$1"; echo; }
have() { command -v "$1" >/dev/null 2>&1; }

echo "===== Interfaces, addresses and routes ====="
have ip && run 'ip addr show' || echo "ip not found"
have ip && run 'ip -brief link'
have ip && run 'ip route'
run 'hostname -I 2>/dev/null || hostname'

echo "===== Connectivity ====="
have ping && run 'ping -c 4 8.8.8.8 || echo "ping failed (no network or ICMP blocked)"'
have ping && run 'ping -c 2 localhost'

echo "===== Sockets and ports ====="
have ss && run 'ss -tuln'
if have netstat; then run 'netstat -tuln'; else echo "netstat not installed (sudo apt install net-tools)"; echo; fi

echo "===== HTTP tools ====="
have curl && run 'curl -I --max-time 10 https://example.com || echo "curl failed (no network)"'
have wget && run 'wget --spider --timeout=10 https://example.com || echo "wget failed (no network)"'

echo "===== SSH ====="
have ssh && run 'ssh -V'
# Remote login (run manually):  ssh username@server_ip

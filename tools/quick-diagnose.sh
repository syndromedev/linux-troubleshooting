#!/bin/bash

echo "===== SYSTEM INFO ====="
uptime

echo "===== DISK ====="
df -h

echo "===== MEMORY ====="
free -m

echo "===== TOP PROCESSES ====="
ps aux --sort=-%cpu | head -10

echo "===== PORTS ====="
ss -tulpn

echo "===== FAILED SERVICES ====="
systemctl --failed

echo "===== LAST ERRORS ====="
journalctl -p 3 -xb | tail -20

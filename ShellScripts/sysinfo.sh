#!/bin/bash

echo "===== SYSTEM INFORMATION ====="
echo "Date and Time: $(date)"
echo "Username: $(whoami)"
echo "Hostname: $(hostname)"
echo "Operating System:"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f2

echo
echo "===== CPU INFORMATION ====="
lscpu | grep -E "Architecture|CPU\(s\)|Model name"

echo
echo "===== MEMORY INFORMATION ====="
free -h

echo
echo "===== DISK INFORMATION ====="
df -h /

echo
echo "===== CURRENT USER ====="
whoami

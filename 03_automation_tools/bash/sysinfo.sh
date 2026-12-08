#!/usr/bin/env bash
# sysinfo.sh - displays key system details: user, host, OS, disk, memory, uptime
# Usage: ./sysinfo.sh

OS_NAME=$(grep '^PRETTY_NAME=' /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')

echo "============================="
echo "    SYSTEM INFORMATION REPORT"
echo "============================="

echo "User: $USER"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "OS: ${OS_NAME:-$(uname -o)}"
echo "Kernel: $(uname -r)"
echo "Disk Usage: $(df -h / | tail -1 | awk '{print $4}') available"
echo "Memory: $(free -h | awk '/^Mem:/ {print $3 " used / " $2 " total (" $7 " available)"}')"
echo "Uptime: $(uptime -p)"
echo "============================="

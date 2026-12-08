#!/usr/bin/env bash
# systemcheck.sh - quick system health check: date, user, uptime, disk, firewall
# Usage: ./systemcheck.sh   (firewall check needs sudo)

echo "=== System Check ==="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Directory: $(pwd)"
echo "Uptime: $(uptime -p)"
echo "Disk Usage: $(df -h ~ | tail -1 | awk '{print $5}') used"

# Firewall check
if ! command -v ufw >/dev/null 2>&1; then
  echo -e "Firewall: \e[33mufw not installed\e[0m"
elif sudo ufw status | grep -q "^Status: active"; then
  echo -e "Firewall: \e[32mSECURE (Active)\e[0m"
else
  echo -e "Firewall: \e[31mWARNING (Inactive)\e[0m"
fi

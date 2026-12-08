#!/usr/bin/env bash
# memory-monitor.sh - checks available memory every few seconds and warns when it is low
# Usage: ./memory-monitor.sh [threshold_mb] [interval_seconds]   (Ctrl+C to stop)

THRESHOLD_MB="${1:-1000}"
INTERVAL="${2:-5}"

while true; do
  clear
  AVAILABLE_MEM=$(free -m | awk '/^Mem:/ {print $7}')

  echo "=== Memory Monitor ($(date '+%H:%M:%S')) ==="

  if [ "$AVAILABLE_MEM" -lt "$THRESHOLD_MB" ]; then
    echo -e "\e[31mWARNING: Available memory is low: ${AVAILABLE_MEM} MB (threshold: ${THRESHOLD_MB} MB)\e[0m"
  else
    echo -e "\e[32mOK: Available memory is healthy: ${AVAILABLE_MEM} MB\e[0m"
  fi

  sleep "$INTERVAL"
done

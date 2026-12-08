#!/usr/bin/env bash

set -euo pipefail

LOG_DIR="$HOME/logs"
LOG_FILE="$LOG_DIR/disk_monitor.log"
TARGET_DIR="/home"
THRESHOLD=80 # warn when usage is at or above this percent

mkdir -p "$LOG_DIR"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

if [ ! -d "$TARGET_DIR" ]; then
  log "ERROR: Directory $TARGET_DIR not found"
  exit 1
fi

log "Starting disk check"

# Filesystem usage for the partition holding TARGET_DIR
usage=$(df --output=pcent "$TARGET_DIR" | tail -1 | tr -dc '0-9')
log "Filesystem usage for $TARGET_DIR: ${usage}%"

# Size of the directory itself (ignore unreadable folders)
size=$(du -sh "$TARGET_DIR" 2>/dev/null | cut -f1 || true)
log "Size of $TARGET_DIR: ${size:-unknown}"

if [ "$usage" -ge "$THRESHOLD" ]; then
  log "WARNING: usage is at or above ${THRESHOLD}%"
fi

log "Check completed"

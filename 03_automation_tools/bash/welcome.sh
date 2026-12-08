#!/usr/bin/env bash
# welcome.sh - greets the user, checks if running as root, and demonstrates error handling
# Usage: ./welcome.sh

echo "Welcome to the automation zone, $USER!"

if [ "$EUID" -eq 0 ]; then
  echo "Warning: You are running this as root!"
else
  echo "Good job running this as a standard user."
fi

echo "This script is running on: $(hostname)"

# Error-handling demo: try to read a file that doesn't exist
DEMO_FILE="/fakefile.txt"
if ! cat "$DEMO_FILE" 2>/dev/null; then
  echo "Caught an error! $DEMO_FILE doesn't exist."
fi

#!/usr/bin/env bash
# signature-tool.sh - prints a colored signature banner
# Usage: ./signature-tool.sh

CYAN='\033[0;36m'
PURPLE='\033[0;35m'
RESET='\033[0m'

printf '\n%b# ∞ 🛡 %bDevRehannaLP%b 🛡 | Linux SysAdmin ∞ #%b\n\n' \
  "$CYAN" "$PURPLE" "$CYAN" "$RESET"

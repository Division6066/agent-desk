#!/usr/bin/env bash
# ============================================================
#  AGENT LAUNCHER - Pick your tool! (Linux/macOS)
#  Windows equivalent: launch.ps1
# ============================================================
set -euo pipefail
cd "$(dirname "$0")"

echo ""
echo "  ============================================="
echo "             AGENT LAUNCHER MENU"
echo "  ============================================="
echo ""
echo "  [1]  UFO          - Windows UI Automation"
echo "  [2]  Web-UI       - Browser Automation"
echo "  [3]  Interpreter  - Code Execution Agent"
echo "  [Q]  Quit"
echo ""

read -rp "Pick a number (1-3) or Q to quit: " choice
case "$choice" in
  1) exec ./launch-ufo.sh ;;
  2) exec ./launch-webui.sh ;;
  3) exec ./launch-interpreter.sh ;;
  q|Q) echo "Bye!"; exit 0 ;;
  *) echo "Invalid choice. Run again!"; exit 1 ;;
esac

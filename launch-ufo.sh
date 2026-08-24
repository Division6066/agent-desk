#!/usr/bin/env bash
# Microsoft UFO - Windows UI automation agent (Linux/macOS)
#
# NOTE: UFO drives the Windows desktop UI (pywin32 / uiautomation), so the
# automation itself only works on Windows. The environment here installs UFO
# and its Linux-compatible dependencies so the code, CLI, and config are ready;
# run it on a Windows machine to actually control applications.
set -euo pipefail
cd "$(dirname "$0")/UFO"
echo "Starting Microsoft UFO..."
exec ./.venv/bin/python -m ufo "$@"

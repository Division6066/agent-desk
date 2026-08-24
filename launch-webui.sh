#!/usr/bin/env bash
# browser-use Web UI (Linux/macOS)
set -euo pipefail
cd "$(dirname "$0")/web-ui"
echo "Starting browser-use Web UI..."
echo "Open http://127.0.0.1:7788 in your browser"
exec ./.venv/bin/python webui.py --ip 127.0.0.1 --port 7788 "$@"

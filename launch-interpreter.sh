#!/usr/bin/env bash
# Open Interpreter - chat-based coding assistant (Linux/macOS)
set -euo pipefail
cd "$(dirname "$0")/open-interpreter"
echo "Starting Open Interpreter..."
exec ./.venv/bin/interpreter "$@"

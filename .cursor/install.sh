#!/usr/bin/env bash
# ============================================================================
# agent-desk — Cloud Agent (Linux) setup
#
# This launcher kit orchestrates three third-party agent tools. On Windows the
# .bat / launch.ps1 scripts expect them under C:\agents\. This script installs
# the same three tools on Linux into per-tool virtual environments managed by
# `uv`, mirroring the folder layout from the README:
#
#   <repo>/open-interpreter/.venv   Open Interpreter (coding agent CLI)
#   <repo>/web-ui/.venv             browser-use Web UI (Gradio, port 7788)
#   <repo>/UFO/.venv                Microsoft UFO (Windows UI automation)
#
# The script is idempotent: rerunning it converges to the same state without
# re-downloading Python runtimes or re-cloning repositories.
# ============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
cd "$REPO_ROOT"

log() { printf '\n\033[1;36m==> %s\033[0m\n' "$*"; }

# --- 1. Ensure uv is available ---------------------------------------------
export PATH="$HOME/.local/bin:$PATH"
if ! command -v uv >/dev/null 2>&1; then
  log "Installing uv (Python environment manager)"
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$PATH"
fi
uv --version

# --- 2. Open Interpreter ----------------------------------------------------
# Classic Python distribution that provides the `interpreter` CLI referenced by
# launch-interpreter.bat. Pin setuptools<81 because open-interpreter 0.4.3 still
# imports pkg_resources, which was removed from newer setuptools.
log "Setting up Open Interpreter"
[ -x open-interpreter/.venv/bin/python ] || uv venv open-interpreter/.venv --python 3.11
uv pip install --python open-interpreter/.venv "setuptools<81" "open-interpreter==0.4.3"

# --- 3. browser-use Web UI --------------------------------------------------
# Gradio app served on http://127.0.0.1:7788 (launch-webui.bat).
log "Setting up browser-use Web UI"
if [ ! -d web-ui/.git ]; then
  git clone --depth 1 https://github.com/browser-use/web-ui.git web-ui
fi
[ -x web-ui/.venv/bin/python ] || uv venv web-ui/.venv --python 3.11
uv pip install --python web-ui/.venv -r web-ui/requirements.txt
[ -f web-ui/.env ] || cp web-ui/.env.example web-ui/.env
web-ui/.venv/bin/python -m playwright install --with-deps chromium

# --- 4. Microsoft UFO -------------------------------------------------------
# Windows UI-automation agent (launch-ufo.bat -> `python -m ufo`). The Windows
# backends (pywin32, uiautomation, ...) are guarded with sys_platform=='win32'
# in requirements.txt, so they are skipped on Linux and the rest installs. The
# code imports and the CLI works here, but actually controlling apps requires
# Windows. UFO pins pandas==1.4.3, whose wheels only cover Python <= 3.10.
log "Setting up Microsoft UFO"
if [ ! -d UFO/.git ]; then
  git clone --depth 1 https://github.com/microsoft/UFO.git UFO
fi
[ -x UFO/.venv/bin/python ] || uv venv UFO/.venv --python 3.10
uv pip install --python UFO/.venv -r UFO/requirements.txt
[ -f UFO/config/ufo/agents.yaml ] || cp UFO/config/ufo/agents.yaml.template UFO/config/ufo/agents.yaml

log "Setup complete. Add your API keys, then launch a tool with ./launch.sh"

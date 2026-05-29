#!/usr/bin/env bash
set -euo pipefail

SCRIPT_NAME="${1:-main.m}"
MATLAB_CMD="${MATLAB_CMD:-matlab}"

if ! command -v wslpath >/dev/null 2>&1; then
  echo "Error: wslpath not found. This script should run inside WSL."
  exit 1
fi

if [ ! -f "$SCRIPT_NAME" ]; then
  echo "Error: MATLAB script not found: $SCRIPT_NAME"
  exit 1
fi

WIN_DIR="$(wslpath -w "$PWD")"

echo "Running MATLAB from Windows..."
echo "Working directory: $WIN_DIR"
echo "Script: $SCRIPT_NAME"
echo "MATLAB command: $MATLAB_CMD"

powershell.exe -NoProfile -Command "
Set-Location -LiteralPath '$WIN_DIR'
& '$MATLAB_CMD' -batch \"run('$SCRIPT_NAME')\"
"

#!/bin/sh
set -eu

command -v curl >/dev/null 2>&1 || { echo "curl is required" >&2; exit 1; }
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="$HOME/.local/bin:$PATH"
fi

uv tool install --force "nugen==2026.12.1"
echo "nugen 2026.12.1 installed. If the command is not found, run: uv tool update-shell"

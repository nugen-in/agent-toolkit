#!/bin/sh
set -eu

command -v curl >/dev/null 2>&1 || { echo "curl is required" >&2; exit 1; }
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

sum() {
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -d' ' -f1; else shasum -a 256 "$1" | cut -d' ' -f1; fi
}

get() {
  curl -fsSL "$1" -o "$TMP/$2"
  [ "$(sum "$TMP/$2")" = "$3" ] || { echo "digest mismatch for $2" >&2; exit 1; }
}

get "https://github.com/nugen-in/agent-toolkit/releases/download/v2026.11.3/nugen-2026.11.3-py3-none-any.whl" "nugen-2026.11.3-py3-none-any.whl" "0a74a3ba65c4b56827508666a7d5d1ba147b83a0fed6dfa252e052543be2917a"
get "https://github.com/nugen-in/sdk-python/releases/download/v2026.11.3/nugen_sdk-2026.11.3-py3-none-any.whl" "nugen_sdk-2026.11.3-py3-none-any.whl" "3afa3df53d0be9159fa41dbf1474d44ac1c6a73f22c804c985ecae6d95310685"

if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="$HOME/.local/bin:$PATH"
fi

uv tool install --force "nugen @ file://$TMP/nugen-2026.11.3-py3-none-any.whl" --with "nugen-sdk @ file://$TMP/nugen_sdk-2026.11.3-py3-none-any.whl"
echo "nugen 2026.11.3 installed. If the command is not found, run: uv tool update-shell"

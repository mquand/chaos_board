#!/usr/bin/env bash
set -euo pipefail

GODOT_BIN="${GODOT_BIN:-$(command -v godot || command -v godot4 || true)}"

if [[ -z "${GODOT_BIN}" ]]; then
  echo "Error: godot/godot4 binary not found in PATH. Set GODOT_BIN=/path/to/godot if needed." >&2
  exit 1
fi

echo "==> Running GUT tests with ${GODOT_BIN}..."
"${GODOT_BIN}" --headless --path . -s addons/gut/gut_cmdln.gd -gconfig=res://.gutconfig.json -gexit

if command -v gdformat >/dev/null 2>&1 && command -v gdlint >/dev/null 2>&1; then
  echo "==> Running gdformat --check & gdlint..."
  gdformat --check core modules content systems ui tests
  gdlint core modules content systems ui tests
else
  echo "==> Skipping gdformat/gdlint (gdtoolkit not installed locally)."
fi

#!/usr/bin/env bash
set -euo pipefail

if ! find . -path ./addons -prune -o -name '*.gd' -print | grep -q .; then
  echo "==> No gameplay GDScript files present yet; skipping GUT & gdtoolkit checks."
  exit 0
fi

GODOT_BIN="${GODOT_BIN:-$(command -v godot || command -v godot4 || true)}"

if [[ -z "${GODOT_BIN}" ]]; then
  echo "Error: godot/godot4 binary not found in PATH. Set GODOT_BIN=/path/to/godot if needed." >&2
  exit 1
fi

if [[ -d tests ]] && find tests -name 'test_*.gd' | grep -q .; then
  echo "==> Running GUT tests with ${GODOT_BIN}..."
  "${GODOT_BIN}" --headless --path . -s addons/gut/gut_cmdln.gd -gconfig=res://.gutconfig.json -gexit
else
  echo "==> No GUT test_*.gd files found under tests/."
fi

if command -v gdformat >/dev/null 2>&1 && command -v gdlint >/dev/null 2>&1; then
  echo "==> Running gdformat --check & gdlint..."
  find . -path ./addons -prune -o -name '*.gd' -exec gdformat --check {} +
  find . -path ./addons -prune -o -name '*.gd' -exec gdlint {} +
else
  echo "==> Skipping gdformat/gdlint (gdtoolkit not installed locally)."
fi

#!/usr/bin/env bash
# Thin wrapper around lint.py so you can `bash scripts/lint.sh`.
# Passes all args straight through. Requires python3 (ships with macOS / most Linux).
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 not found. Install it, or read scripts/lint.py to run the checks by hand." >&2
  exit 2
fi
exec python3 "$DIR/lint.py" "$@"

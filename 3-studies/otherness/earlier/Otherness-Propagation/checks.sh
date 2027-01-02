#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for path in sessions/reach seven/seven seven/schedule; do
  python3 -B "$path.py" > "$tmp/check"
  diff -u "$path.log" "$tmp/check"
  echo "PASS $path"
done
if [ "${1:-}" = "--history" ]; then
  python3 -B sessions/replay.py
  python3 -B history/legacy.py
  python3 -B formulas/replay.py
fi

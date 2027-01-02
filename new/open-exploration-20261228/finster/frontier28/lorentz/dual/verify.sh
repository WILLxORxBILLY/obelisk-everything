#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -B prove.py
python3 -B replay.py
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
sed '2d' cover.csv > "$tmp"
if python3 -B replay.py "$tmp" >/dev/null 2>&1; then exit 1; fi
echo 'PASS incomplete ledger rejected'

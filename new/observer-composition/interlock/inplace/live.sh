#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work=$(mktemp -d)
python3 -B pack.py "$work" >"$work/proof" 2>"$work/tape.log" || { cat "$work/tape.log";exit 1; }
cmp checks.log "$work/proof"
cmp ../evidence/tape.bin "$work/tape.bin"
cmp ../evidence/fixtures.txt "$work/fixtures.txt"
cat "$work/tape.log"
g++ -std=c++17 -Wall -Wextra -Werror -O3 live.cpp -o "$work/live"
"$work/live" "$work/tape.bin" <"$work/fixtures.txt"

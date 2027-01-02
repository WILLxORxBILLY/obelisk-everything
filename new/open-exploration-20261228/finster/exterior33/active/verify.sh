#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -std=c++17 -O2 -fsanitize=undefined -fno-sanitize-recover check.cpp -o "$tmp/check"
"$tmp/check" >"$tmp/tree" 2>"$tmp/counters"
cat "$tmp/counters"
cmp "$tmp/tree" tree.bin
sha256sum tree.bin
python3 -B audit.py tree.bin
python3 -B control.py
lean -j1 Active.lean

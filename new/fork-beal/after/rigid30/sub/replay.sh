#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -std=c++17 -O2 -Wall -Wextra -pedantic sub.cpp -o "$tmp/sub"
"$tmp/sub" > "$tmp/reject.csv" 2> "$tmp/check.log"
cmp "$tmp/reject.csv" reject.csv
cmp "$tmp/check.log" check.log
cat check.log
python3 -IB audit.py

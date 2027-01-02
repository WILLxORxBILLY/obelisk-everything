#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -IB tables.py > "$tmp/data" 2> "$tmp/log"
diff -u tables.log "$tmp/log"
g++ -std=c++17 -O3 -Wall -Wextra peel.cpp -o "$tmp/peel"
"$tmp/peel" < "$tmp/data" | diff -u peel.csv -
cat tables.log peel.csv

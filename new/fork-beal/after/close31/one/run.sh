#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -IB tables.py > "$tmp/cases"
g++ -std=c++17 -O3 -march=native -Wall -Wextra search.cpp -o "$tmp/search"
"$tmp/search" < "$tmp/cases" > "$tmp/check"
if [[ ${1:-} == --write ]]; then cp "$tmp/cases" cases.txt; cp "$tmp/check" check.csv; fi
diff -u cases.txt "$tmp/cases"
diff -u check.csv "$tmp/check"
cat check.csv

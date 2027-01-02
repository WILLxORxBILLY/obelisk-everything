#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'unlink "$tmp/planes"; unlink "$tmp/result"; rmdir "$tmp"' EXIT
{
 python3 -IB cut.py
 g++ -O3 -Wall -std=c++17 planes.cpp -o "$tmp/planes"
 python3 -IB planes.py | "$tmp/planes"
} >"$tmp/result"
diff -u cut.log "$tmp/result"
cat "$tmp/result"

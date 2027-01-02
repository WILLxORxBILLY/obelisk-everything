#!/bin/sh
set -eu
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 -B check.py
lean -j1 Repair.lean >"$d/result"
cmp "$d/result" lean.log
cat lean.log

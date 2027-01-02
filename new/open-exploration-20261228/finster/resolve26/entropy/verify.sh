#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B read.py >"$w/log"
cmp read.log "$w/log"
cat read.log
head -n -1 tree.txt >"$w/bad"
if python3 -B read.py "$w/bad" >"$w/error" 2>&1; then exit 1; fi
grep -q 'ValueError' "$w/error"
echo "Truncated tree rejected"
lean -j1 Frame.lean >"$w/lean"
cmp lean.log "$w/lean"
cat lean.log

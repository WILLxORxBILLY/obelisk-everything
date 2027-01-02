#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B check.py >"$w/log"
cmp check.log "$w/log"
lean -j1 Difference.lean >"$w/lean"
cmp lean.log "$w/lean"
cat "$w/log"
echo 'Lift closure, native repair and Lean matched'

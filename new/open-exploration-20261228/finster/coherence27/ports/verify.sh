#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for f in check panel solve;do
 python3 -B "$f.py" >"$w/$f.log"
 cmp "$f.log" "$w/$f.log"
done
lean -j1 Scalar.lean >"$w/lean.log"
cmp lean.log "$w/lean.log"
cat check.log panel.log
echo 'Partition replay, all reversals and Lean matched'

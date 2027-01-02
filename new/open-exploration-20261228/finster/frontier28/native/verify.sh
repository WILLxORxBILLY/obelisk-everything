#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for f in native frames;do
 python3 -B "$f.py" >"$w/$f"
 cmp "$f.log" "$w/$f"
 cat "$w/$f"
done
lean -j1 Conference.lean >"$w/lean"
cmp lean.log "$w/lean"
echo 'Lean matched'

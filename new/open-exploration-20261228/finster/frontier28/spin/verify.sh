#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
for f in check cert replay;do
 python3 -B "$f.py" > "$w/$f"
 cmp "$f.log" "$w/$f"
 cat "$w/$f"
done
lean -j1 Factor.lean >"$w/lean"
cmp lean.log "$w/lean"
# Duplicate a cell to invalidate disjointness before full traversal.
sed '2p' mesh.csv >"$w/mesh.csv"
cp replay.py "$w/"
if (cd "$w"; python3 -B replay.py) >"$w/bad" 2>&1;then exit 1;fi
grep -q AssertionError "$w/bad"
echo 'Overlapping ledger rejected. Lean matched.'

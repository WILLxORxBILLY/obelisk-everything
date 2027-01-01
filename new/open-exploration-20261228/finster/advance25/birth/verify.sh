#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B read.py polar.ledger >"$w/read.log"
head -n -1 polar.ledger >"$w/broken"
if python3 -B read.py "$w/broken" >"$w/bad" 2>&1;then exit 1;fi
grep -q 'ValueError' "$w/bad"
echo 'Rejected missing polar leaf'
python3 -B polar.py "$w/polar.ledger" >"$w/polar.log"
cmp "$w/polar.ledger" polar.ledger
cp paths.py "$w"
(cd "$w";python3 -B paths.py >paths.log)
cmp "$w/paths.csv" paths.csv
cmp "$w/fixtures.json" fixtures.json
lean -j1 Birth.lean >"$w/lean.log"
for f in polar read paths lean; do cmp "$f.log" "$w/$f.log";cat "$f.log";done

#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B cert.py
python3 -B replay.py
python3 -B debit.py
python3 -B matrix.py
lean -j1 Payment.lean >"$w/lean"
cmp lean.log "$w/lean"
cat lean.log
cp replay.py "$w/"
sed '1d' radii.csv >"$w/radii.csv"
if (cd "$w";python3 -B replay.py) >"$w/neg" 2>&1;then exit 1;fi
grep -q AssertionError "$w/neg"
echo 'Missing price cell rejected'

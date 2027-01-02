#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
dir=$PWD
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp Rigid.lean read.py check.py "$w/"
cd "$w"
python3 -B check.py > check.log
python3 -B read.py > read.log
lean -j1 Rigid.lean > lean.log
for f in check.log read.log lean.log branch.csv four.json competitor.json; do
    cmp "$f" "$dir/$f"
    printf '%s verified\n' "$f"
done

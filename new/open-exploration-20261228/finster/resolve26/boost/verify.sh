#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
dir=$PWD
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp Boost.lean prove.py audit.py "$w/"
cd "$w"
python3 -B prove.py > prove.log
python3 -B audit.py > audit.log
lean -j1 Boost.lean > lean.log
for f in slabs.csv prove.log audit.log lean.log; do
    cmp "$f" "$dir/$f"
    printf '%s verified\n' "$f"
done

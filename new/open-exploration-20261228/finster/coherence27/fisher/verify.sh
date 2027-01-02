#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp check.py Threshold.lean "$w"
(cd "$w" && python3 -B check.py >check.log && lean -j1 Threshold.lean >lean.log)
for f in check.log lean.log levels.csv parity.csv;do cmp "$f" "$w/$f";done
cat "$w/check.log"
echo 'Fisher scalar core and two tables verified'

#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp audit.py check.py Price.lean "$w"
(cd "$w"; python3 -B check.py >check.log;python3 -B audit.py >audit.log; lean -j1 Price.lean >lean.log)
for f in charts.csv check.log audit.log lean.log;do cmp "$f" "$w/$f";done
sed '2d' charts.csv >"$w/short.csv"
if python3 -B audit.py "$w/short.csv" >"$w/err" 2>&1;then exit 1;fi
grep -q AssertionError "$w/err"
cat check.log audit.log
echo 'Short ledger rejected, Lean matched'

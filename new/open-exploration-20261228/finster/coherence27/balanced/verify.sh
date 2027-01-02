#!/bin/sh
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
python3 -B native.py >"$w/native.log"; cmp native.log "$w/native.log"
python3 -B cuts.py >"$w/cuts.log"; cmp cuts.log "$w/cuts.log"
dir=$PWD
cp matrices.txt check.py replay.py glue.py Lift.lean "$w"
cd "$w"
python3 -B check.py >check.log
python3 -B replay.py >replay.log
sed '2d' ledger.csv >cut.csv
if python3 -B replay.py cut.csv >err 2>&1; then exit 1; fi
grep -q AssertionError err
python3 -B glue.py >glue.log
lean -j1 Lift.lean >lean.log
for f in degrees.csv glue.log check.log ledger.csv replay.log lean.log;do
 cmp "$f" "$dir/$f";done
tail -1 replay.log
cat native.log
cat glue.log
echo 'Missing cell rejected and Lean matches'

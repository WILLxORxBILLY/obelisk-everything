#!/bin/sh
set -eu
cd "$(dirname "$0")"
d="$PWD"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
cp *.py *.lean matrices.txt "$w/"
cd "$w"
python3 -B check.py >check.log
cmp check.log "$d/check.log"
cmp ledger.csv "$d/ledger.csv"
python3 -B replay.py >replay.log
cmp replay.log "$d/replay.log"
tail -1 replay.log
sed '2d' ledger.csv >cut.csv
if python3 -B replay.py cut.csv >error 2>&1;then exit 1;fi
grep -q AssertionError error
echo "Missing rectangle rejected"
lean -j1 Bridge.lean >lean.log
cmp lean.log "$d/lean.log"
echo "Scalar Lean controls matched"

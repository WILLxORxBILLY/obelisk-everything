#!/bin/sh
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
w=$(mktemp -d);trap 'rm -rf "$w"' EXIT
(cd ../interval
python3 -B prepare.py "$w" 23/200
python3 -B tensors.py "$o" 1 >"$w/tensors"
python3 -B coefficients.py "$o" "$w/tensors" 1 >"$w/coefficients.log"
python3 -B gram.py "$o" "$w/levels.csv" 23/200 >"$w/gram.log")
for a in coefficients.log gram.log levels.csv;do cmp "$a" "$w/$a";done
python3 -B edge.py "$w"
sh "$w/wide/build" "$w/check" "$w/wide/check.cpp"
"$w/check" "$w/tensors" "$w/trees" "$w/modes" >"$w/part"
cmp replay.log "$w/part";cat "$w/part"
python3 -B difference.py "$w" "$o" >"$w/diff.log"
cmp diff.log "$w/diff.log"
cp charge.cpp "$w/wide"
sh "$w/wide/build" "$w/pay" "$w/wide/charge.cpp"
"$w/pay" "$w/diff" <ledger/open.txt >"$w/charge.csv"
cmp charge.csv "$w/charge.csv"
python3 -B cover.py "$w" >"$w/cover.log"
for a in cover.log vertices.csv cross.ids;do cmp "$a" "$w/$a";done
cat cover.log
# Removing any one charge must fail the joining test.
mkdir "$w/ledger";cp cover.py initial.txt "$w";cp ledger/open.txt ledger/boxes1024.csv "$w/ledger"
sed -i '$d' "$w/charge.csv"
if (cd "$w";python3 -B cover.py .) >"$w/reject" 2>&1;then exit 1;fi
grep -q 'AssertionError' "$w/reject"
echo 'Rejected missing charge'

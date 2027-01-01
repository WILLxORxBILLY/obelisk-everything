#!/bin/sh
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
w=$(mktemp -d);trap 'rm -rf "$w"' EXIT
(cd ../../frontier24/interval
python3 -B prepare.py "$w" 23/200
python3 -B tensors.py "$o" 1 >"$w/tensors"
python3 -B coefficients.py "$o" "$w/tensors" 1 >"$w/coefficients.log"
python3 -B gram.py "$o" "$w/levels.csv" 23/200 >"$w/gram.log")
for a in coefficients.log gram.log levels.csv;do cmp "../../frontier24/lower/$a" "$w/$a";done
ulimit -c 0
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
cp bound.h read.cpp "$w/wide/"
cp -r "$w/wide" "$w/final"
patch -s --fuzz=0 "$w/final/bound.h" <half.patch
sed '/^int main(/,$d' read.cpp >"$w/final/parser.h"
cp last.cpp "$w/final/"
sh "$w/final/build" "$w/last" "$w/final/last.cpp"
"$w/last" "$w/tensors" last.trees >"$w/end"
cmp last.log "$w/end";cat "$w/end"
head -c -1 last.trees >"$w/bad"
if "$w/last" "$w/tensors" "$w/bad" >"$w/reject" 2>&1;then exit 1;fi
grep -q 'Assertion' "$w/reject"
echo 'Rejected missing terminal byte'
python3 -B unpack.py "$w"
sh "$w/wide/build" "$w/read" "$w/wide/read.cpp"
"$w/read" "$w/tensors" "$w/trees" "$w/modes" ../../frontier24/lower/ledger/open.txt >"$w/results"
cmp replay.log "$w/results";cat "$w/results"
if test "${2:-}" = search; then sh discover.sh "$w"; fi

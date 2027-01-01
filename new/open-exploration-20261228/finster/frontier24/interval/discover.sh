#!/bin/sh
# Optional rediscovery in a new, empty output folder.
set -eu
cd "$(dirname "$0")"
origin=$(realpath "$1")
mkdir "$2"; a=$(realpath "$2");p=$a/output;mkdir "$p"
case "$3" in
mid) price=3/25; fraction=1/2; set -- pass:10 next:71 round:82;;
low) price=23/200; fraction=1; set -- pass:10 round:82;;
*) exit 2;;
esac
python3 -B prepare.py "$a" "$price"
python3 -B tensors.py "$origin" "$fraction" >"$a/tensors"
for n in early wide;do sh "$a/$n/build" "$a/$n/run" "$a/$n/run.cpp";done
# A capped, incomplete discovery pass deliberately exits 1.
first(){
  key=$1;shift
  status=0
  "$@" >"$a/$key.log" || status=$?
  test "$status" = 1
  awk '$4==0{print $1}' "$a/$key.log" >"$a/$key.fail"
  test -s "$a/$key.fail"
}
if test "$fraction" = 1; then
  first pass "$a/wide/run" "$a/tensors" 0 1 750 "$a/pass.bin" 1
  sort -nr "$a/pass.fail" >"$a/hard"
  limit=500000
else
  first pass "$a/early/run" "$a/tensors" 0 1 600 "$a/pass.bin" 1
  sort -n "$a/pass.fail" >"$a/ids"
  first next "$a/early/run" "$a/tensors" 0 0 2600 "$a/next.bin" 7 <"$a/ids"
  sort -nr "$a/next.fail" >"$a/hard"
  limit=1100000
fi
"$a/wide/run" "$a/tensors" 1 0 "$limit" "$a/round.bin" 8 <"$a/hard" >"$a/round.log"
(cd ../../residual/proof; python3 -B ledger.py "$a" "$p/ledger" "$@") >"$p/assemble.log"
python3 -B effort.py "$p/ledger" "$a" >"$p/effort.csv"
cat "$p/assemble.log" "$p/effort.csv"

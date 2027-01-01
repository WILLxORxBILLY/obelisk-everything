#!/bin/sh
# Optional regeneration of all uncharged trees. A nonempty stronger residual is EXPECTED twice.
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
mkdir "$2"; w=$(realpath "$2")
(cd ../interval;python3 -B prepare.py "$w" 23/200;python3 -B tensors.py "$o" 1 >"$w/tensors")
sh "$w/wide/build" "$w/run" "$w/wide/run.cpp"
partial(){
 status=0
 "$@" || status=$?
 test "$status" -eq 1
}
partial "$w/run" "$w/tensors" 0 1 750 "$w/pass.bin" 1 >"$w/pass.log"
(cd ../../residual/proof;partial python3 -B ledger.py "$w" "$w/start" pass:10) >"$w/pass.summary"
cmp initial.txt "$w/start/open.txt"
python3 -B cover.py "$w" >"$w/cover.log"
"$w/run" "$w/tensors" 1 0 20000 "$w/cross.bin" 8 <"$w/cross.ids" >"$w/cross.log"
(cd ../../residual/proof;partial python3 -B ledger.py "$w" "$w/ledger" pass:10 cross:82) >"$w/assemble.log"
cmp assemble.log "$w/assemble.log"
for n in ledger/*;do cmp "$n" "$w/$n";done
cat "$w/assemble.log"

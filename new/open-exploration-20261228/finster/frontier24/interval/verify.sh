#!/bin/sh
# Check a sealed certificate. No search required.
set -eu
cd "$(dirname "$0")"
origin=$(realpath "$1")
name="${2:-mid}"
if test "$name" = mid;then price=3/25; fraction=1/2; p=.
else test "$name" = low; price=23/200; fraction=1; p=../lower;fi
work=$(mktemp -d);trap 'rm -rf "$work"' EXIT
ulimit -c 0
python3 -B prepare.py "$work" "$price"
sh "$work/wide/build" "$work/reader" "$work/wide/read.cpp"
python3 -B gram.py "$origin" "$work/levels.csv" "$price" >"$work/gram.log"
python3 -B tensors.py "$origin" "$fraction" >"$work/tensors"
python3 -B coefficients.py "$origin" "$work/tensors" "$fraction" >"$work/coefficients.log"
python3 -B effort.py "$p/ledger" >"$work/effort.csv"
for n in gram.log levels.csv coefficients.log effort.csv;do cmp "$p/$n" "$work/$n";done
test ! -s "$p/ledger/open.txt"
python3 -B ../../residual/proof/unpack.py "$p/ledger" "$work"
(cd "$work";sha256sum trees modes tensors) >"$work/unpacked.sha256"
cmp "$p/unpacked.sha256" "$work/unpacked.sha256"
# Corrupt a complete certificate. A zero length at root 0 must abort.
python3 -B - "$work" <<'PY'
import sys,pathlib
p=pathlib.Path(sys.argv[1])
(p/'bad').write_bytes(bytes(8)+(p/'trees').read_bytes()[8:])
PY
if ("$work/reader" "$work/tensors" "$work/bad" "$work/modes") >"$work/reject" 2>&1;then exit 1;fi
grep -Fq 'h[1]>0' "$work/reject"
echo "$name invalid tree rejected"
"$work/reader" "$work/tensors" "$work/trees" "$work/modes" >"$work/replay.log"
cmp "$p/replay.log" "$work/replay.log"; cat "$work/replay.log"

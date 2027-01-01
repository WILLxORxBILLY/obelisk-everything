#!/bin/sh
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
export OPENBLAS_NUM_THREADS=1
test -x "$B"
if test -e data.sha256;then sha256sum -c data.sha256 >/dev/null;fi
if test "${2:-full}" = full; then
 sh ../frontier24/verify.sh "$o" >"$w/parent"
 cmp ../frontier24/verification.log "$w/parent"
fi
sh global/verify.sh "$o"
for f in check replay contacts;do
 (cd slope;python3 -B "$f.py") >"$w/$f"
 cmp slope/"$f".log "$w/$f"
 cat "$w/$f"
done
(cd slope;lean -j1 Exact.lean) >"$w/formal"
cmp slope/lean.log "$w/formal"
echo 'Insertion scalar lemmas checked'
sh harmonic/replay.sh
sh selector/verify.sh >"$w/selector"
cmp selector/verification.log "$w/selector"
cat selector/native.log
sh birth/verify.sh >"$w/birth"
cmp birth/verification.log "$w/birth"
cat "$w/birth"
sh quantized/verify.sh
python3 -B native.py >"$w/native"
cmp native.log "$w/native";cat "$w/native"
python3 -B compose.py >"$w/compose";cmp compose.log "$w/compose";cat "$w/compose"
cp transport.py "$w/";(cd "$w";python3 -B transport.py >transport.log)
cmp transport.csv "$w/transport.csv";cmp transport.log "$w/transport.log";cat transport.log
(cd symmetry;python3 -B check.py) >"$w/group";cmp symmetry/check.log "$w/group";cat symmetry/check.log
(cd atlas;cp Selection.html "$w/page";python3 -B build.py;cmp "$w/page" Selection.html;sha256sum -c images.sha256)
if test -e data.sha256;then sha256sum -c data.sha256 >/dev/null;fi
echo 'All new controls matched'

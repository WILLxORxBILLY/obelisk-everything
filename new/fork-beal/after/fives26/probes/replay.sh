#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${BIN:?absolute path to obelisk-lang}" "${M:?built mathlib}"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cp ../../../Protected.lean "$d"/
(cd "$d";lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean)|diff -u ../../../logs/Protected.log -
export LEAN_PATH="$d:$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean;do export LEAN_PATH="$LEAN_PATH:$lib";done
lean -j2 -DwarningAsError=true Shift.lean |diff -u Shift.log -
python3 -IB probe.py "$BIN"|diff -u probes.log -
python3 -IB rigid.py "$BIN"|diff -u rigid.log -
echo "PASS five Lean declarations, two fourteen-probe layouts, 8 native verdict pairs and 16383 nonzero shifts"

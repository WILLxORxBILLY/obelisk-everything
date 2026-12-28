#!/bin/bash
# Recheck the firing-rule Lean files. Usage: build.sh WORK
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$HERE/../../.." && pwd)"; W="$1"
L15="$W/lean-4.15.0-linux/bin/lean"; L36="$W/lean-4.36.0-linux/bin/lean"; fail=0
for f in PairLaw QuarterTurn Orders Formulation Necessity UpdateForm Grown; do
  out=$(cd "$HERE" && timeout 1200 "$L15" "$f.lean" 2>&1); echo "$out" | grep -q "error\|sorryAx" && { echo "FAIL $f"; fail=1; } || echo "PASS $f"
done
out=$(cd "$HERE" && timeout 1500 "$L36" -j1 Readings.lean 2>&1); echo "$out" | grep -q "error\|sorryAx" && { echo "FAIL Readings"; fail=1; } || echo "PASS Readings"
K="$W/firing-kernel"; R="$REPO/1-obl-language/20261222-repo-obelisk-obl-foundations"
rm -rf "$K" && mkdir -p "$K/Obelisk" && cp "$R/sources/obelisk-v7/core/Obelisk/Recovery.lean" "$K/Obelisk/" && cp "$R/fundamental-9d56c052/lean/Fundamental.lean" "$HERE/Distinction.lean" "$K/"
LP="$K:$("$L15" --print-libdir)"
(cd "$K" && "$L15" -o Obelisk/Recovery.olean Obelisk/Recovery.lean >/dev/null 2>&1 && LEAN_PATH="$LP" "$L15" -o ObeliskFundamental.olean Fundamental.lean >/dev/null 2>&1)
out=$(cd "$K" && LEAN_PATH="$LP" "$L15" Distinction.lean 2>&1); echo "$out" | grep -q "error\|sorryAx" && { echo "FAIL Distinction"; fail=1; } || echo "PASS Distinction"
exit $fail

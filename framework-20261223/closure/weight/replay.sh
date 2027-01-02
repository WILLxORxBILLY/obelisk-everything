#!/bin/bash
# Replay of closure/weight (framework session, Jan 2, 2027). Needs python3. Optional: OBL=/path/to/obelisk-lang;
# LEAN_BIN=/path/to/lean-4.15.0/bin and MATHPROJ=/path/to/a Mathlib v4.15.0 project.
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
python3 -I weight_scan.py > "$T/scan.log" && cmp -s "$T/scan.log" weight_scan.log && ok "weight_scan.py matches weight_scan.log" || bad "weight_scan.py"
mkdir -p "$T/g/obl"; cp weight_scan.py gen_obl.py plate.py weight_scan.log "$T/g/"
(cd "$T/g" && python3 -I gen_obl.py && python3 -I plate.py) || bad "gen_obl.py / plate.py"
for f in obl/W1_pair.obl obl/W2_e6_readers.obl obl/W3_row_control.obl PLATE-weight.svg; do cmp -s "$T/g/$f" "$f" && ok "$f rebuilt byte for byte" || bad "$f"; done
if [ -n "${OBL:-}" ]; then
  for F in obl/W1_pair.obl obl/W2_e6_readers.obl obl/W3_row_control.obl; do
    "$OBL" run "$F" > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
    n=$(grep -cE '^(prove|refute) ' "$F"); b=0
    for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T/flip.obl"
      "$OBL" run "$T/flip.obl" > "$T/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
    [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b flips not refused"
  done
else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ] && [ -n "${MATHPROJ:-}" ]; then
  cp lean/ReaderWeight.lean "$MATHPROJ/PReaderWeightReplay.lean"
  (cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env lean PReaderWeightReplay.lean) > "$T/rw.log" 2>&1
  rm -f "$MATHPROJ/PReaderWeightReplay.lean"
  cmp -s "$T/rw.log" lean/ReaderWeight.log && ok "ReaderWeight.lean compiles, axioms as logged" || bad "ReaderWeight.lean"
else echo "skip Lean (set LEAN_BIN and MATHPROJ)"; fi
rm -rf "$T"; [ "$fail" = 0 ] && echo "ALL PASS" || echo "SOME FAIL"; exit $fail

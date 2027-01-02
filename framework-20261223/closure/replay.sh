#!/bin/bash
# Replay of the primitive closure audit (framework session, Jan 1, 2027). Run from anywhere.
# Optional: OBL=/path/to/obelisk-lang ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; LEAN_BIN=/path/to/lean-4.15.0/bin
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }
python3 -I cross_sign.py > "$T/log" && cmp -s "$T/log" cross_sign.log && ok "cross_sign.py matches cross_sign.log" || bad "cross_sign.py"
python3 -I past_share.py > "$T/plog" && cmp -s "$T/plog" past_share.log && ok "past_share.py matches past_share.log" || bad "past_share.py"
python3 -I ways_check.py > "$T/wlog" && cmp -s "$T/wlog" ways_check.log && ok "ways_check.py matches ways_check.log" || bad "ways_check.py"
python3 -I twins_in_past.py > "$T/tw1" && cmp -s "$T/tw1" twins_in_past.log && ok "twins_in_past.py matches its log" || bad "twins_in_past.py"
python3 -I twins_deep.py > "$T/tw2" && cmp -s "$T/tw2" twins_deep.log && ok "twins_deep.py matches its log" || bad "twins_deep.py"
python3 -I twist_check.py > "$T/tc" && cmp -s "$T/tc" twist_check.log && ok "twist_check.py matches its log" || bad "twist_check.py"
python3 -I two_lines.py > "$T/tlog" && cmp -s "$T/tlog" two_lines.log && ok "two_lines.py matches two_lines.log" || bad "two_lines.py"
python3 -I one_orbit.py > "$T/olog" && cmp -s "$T/olog" one_orbit.log && ok "one_orbit.py matches one_orbit.log (trees holding E6: one orbit)" || bad "one_orbit.py"
python3 -I experienced.py > "$T/elog" && cmp -s "$T/elog" experienced.log && ok "experienced.py matches experienced.log" || bad "experienced.py"
(python3 -I ownstep_share.py 2; python3 -I ownstep_share.py 3) > "$T/olog" && cmp -s "$T/olog" ownstep_share.log && ok "ownstep_share.py matches ownstep_share.log (about a minute)" || bad "ownstep_share.py"
mkdir -p "$T/g/obl" && cp gen_obl.py plate.py cross_sign.py "$T/g/" && (cd "$T/g" && python3 -I gen_obl.py && python3 -I plate.py >/dev/null)
for f in obl/X1_common.obl obl/X2_silent.obl obl/X3_mixed.obl PLATE-cross.svg; do cmp -s "$T/g/$f" "$f" && ok "$f rebuilt byte for byte" || bad "$f"; done
if [ -n "${OBL:-}" ]; then
  for F in obl/*.obl; do
    "$OBL" run "$F" > "$T/o.json" 2>&1; grep -q '"all_satisfied":true' "$T/o.json" || { bad "$F not satisfied"; continue; }
    n=$(grep -cE '^(prove|refute) ' "$F"); b=0
    for k in $(seq 1 "$n"); do
      awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T/flip.obl"
      "$OBL" run "$T/flip.obl" > "$T/f.json" 2>&1
      [ "$(grep -o '"satisfied":false' "$T/f.json" | wc -l)" = 1 ] && [ "$(grep -ci parse "$T/f.json")" = 0 ] || b=$((b+1))
    done
    [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each flip refused alone" || bad "$F: $b bad flips"
  done
else echo "skip .obl (set OBL)"; fi
if [ -n "${MATHPROJ:-}" ] && [ -n "${LEAN_BIN:-}" ]; then
  for f in ClosureSign ExperiencedShare GoesOnOrder; do cp ../checks/$f.lean "$MATHPROJ/P$f.lean"
  (cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env lean P$f.lean) > "$T/lean.log" 2>&1 && cmp -s "$T/lean.log" ../checks/$f.log && ok "$f.lean compiles, axioms as logged" || bad "$f.lean"; done
else echo "skip Lean (set MATHPROJ and LEAN_BIN)"; fi
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
rm -rf "$T"; exit $fail

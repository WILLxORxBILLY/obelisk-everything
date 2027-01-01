#!/bin/bash
# Replay of closure/midnight (framework session, Jan 1, 2027). Needs python3 (standard library). About 10 minutes.
# Optional: OBL=/path/to/obelisk-lang (native judgments with the flip test); LEAN_BIN=/path/to/lean-4.15.0/bin and
# MATHPROJ=/path/to/a Mathlib v4.15.0 project (the Lean file); node with Playwright (the page).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }
sha256sum -c SHA256SUMS --quiet && ok "SHA256SUMS" || bad "SHA256SUMS"
cp -r "$D"/*.py "$D"/*.log "$D"/*.svg "$T"/ 2>/dev/null; mkdir -p "$T/obl"
for s in link_model own_past register_reader link_general reversal_check; do
  (cd "$T" && python3 -I "$s.py" > "$s.new" 2>&1) && cmp -s "$T/$s.new" "$D/$s.log" && ok "$s.py matches $s.log" || bad "$s.py"
done
(cd "$T" && python3 -I gen_obl.py > /dev/null) && for f in M1_direction M2_message_link M3_own_past_select; do cmp -s "$T/obl/$f.obl" "$D/obl/$f.obl" && ok "obl/$f.obl rebuilt byte for byte" || bad "obl/$f.obl"; done
(cd "$T" && python3 -I plates.py > /dev/null && python3 -I atlas_build.py > /dev/null) && for f in PLATE-1-direction.svg PLATE-2-link-end.svg PLATE-3-backreaction.svg PLATE-4-own-past.svg atlas.html; do cmp -s "$T/$f" "$D/$f" && ok "$f rebuilt byte for byte" || bad "$f"; done
if [ -n "${OBL:-}" ]; then
  for F in obl/M1_direction.obl obl/M2_message_link.obl obl/M3_own_past_select.obl; do
    "$OBL" run "$F" > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
    n=$(grep -cE '^(prove|refute) ' "$F"); b=0
    for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T/flip.obl"
      "$OBL" run "$T/flip.obl" > "$T/f.json" 2>&1; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] && [ "$(grep -ci parse "$T/f.json")" = 0 ] || b=$((b+1)); done
    [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b flips not refused"
  done
else echo "skip the native judgments (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ] && [ -n "${MATHPROJ:-}" ]; then
  cp lean/MidnightLink.lean "$MATHPROJ/MidnightLinkReplay.lean"
  (cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env lean MidnightLinkReplay.lean) > "$T/lean.out" 2>&1
  grep -q "error\|sorryAx" "$T/lean.out" && bad "MidnightLink.lean" || { diff <(grep "axioms" "$T/lean.out") <(grep "axioms" lean/MidnightLink.log) > /dev/null && ok "MidnightLink.lean compiles, axioms as logged ($(grep -c 'axioms' lean/MidnightLink.log) theorems)" || bad "MidnightLink.lean axioms differ"; }
  rm -f "$MATHPROJ/MidnightLinkReplay.lean"
else echo "skip the Lean file (set LEAN_BIN and MATHPROJ)"; fi
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then
  NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.cjs && ok "atlas.html in the browser" || bad "atlas.html"
else echo "skip the page check (no playwright)"; fi
rm -rf "$T"
[ "$fail" = 0 ] && echo "ALL PASS" || { echo "SOME CHECKS FAILED"; exit 1; }

#!/usr/bin/env bash
# One run of everything in this folder. Needs: python3 with numpy; optional: LEAN (Lean 4.15.0) and MATHLIB_LEAN_PATH for PastBounds.lean.
# The eight 16^3 runs take about four minutes on four cores. The extra 20^3 logs are rerun only with FULL=1 (about six minutes more).
# Optional: OBL = the obelisk-lang binary, for native/Company.obl.
set -uo pipefail
cd "$(dirname "$0")"; W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean, Mathlib"
if [ -n "${MATHLIB_LEAN_PATH:-}" ] && [ -n "${LEAN:-}" ]; then cp PastBounds.lean "$W/"; ( cd "$W" && LEAN_PATH="$W:$MATHLIB_LEAN_PATH" "$LEAN" PastBounds.lean > PastBounds.log 2>&1 ) || fail PastBounds
  grep -qE 'error|sorryAx' "$W/PastBounds.log" && fail "PastBounds has an error or a gap"; cmp -s "$W/PastBounds.log" logs/PastBounds.log || fail "PastBounds.log differs"; cat "$W/PastBounds.log"
else say "NOT RUN (set LEAN and MATHLIB_LEAN_PATH); last result:"; cat logs/PastBounds.log; fi
say "== .obl: the file, then each judgment turned over alone"
if [ -n "${OBL:-}" ]; then f=native/Company.obl; "$OBL" run $f > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' $f); held=0
  for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($1=="refute") sub(/^refute/,"prove"); else if($0~/covers/) sub(/^prove/,"refute"); else if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' $f > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
  [ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail $f; say "Company.obl: exit $r, $n judgments, $held of $n refused when turned over"
else say "NOT RUN (set OBL to the obelisk-lang binary)"; fi
say "== runs (fixed seeds, so the logs come out the same)"
for a in "meaning 16 10 0" "meaning 16 10 1" "company 16 12 0" "company 16 12 1" "next 16 16 0" "next 16 16 1" "half 16 12 0" "overlap 16 12 0"; do set -- $a
  python3 -I pasts.py $1 $2 $3 $4 > "$W/$1-$2-$4.log" || fail "$1 $4"; cmp -s "$W/$1-$2-$4.log" logs/$1-$2-$4.log && say "$1-$2-$4: as logged" || fail "$1-$2-$4.log differs"; done
if [ -n "${FULL:-}" ]; then for a in "meaning 20 12 0" "company 20 12 0"; do set -- $a; python3 -I pasts.py $1 $2 $3 $4 > "$W/x.log"; cmp -s "$W/x.log" logs/extra-$1-$2-$4.log && say "extra $1-$2-$4: as logged" || fail "extra $1-$2-$4 differs"; done; fi
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

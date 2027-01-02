#!/usr/bin/env bash
# One run of everything in this folder. Needs: python3 with numpy. Optional: LEAN (Lean 4.15.0) and MATHLIB_LEAN_PATH for Lasts.lean;
# OBL = the obelisk-lang binary, for the native files. About one minute.
set -uo pipefail
cd "$(dirname "$0")"; W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean, Mathlib"
if [ -n "${MATHLIB_LEAN_PATH:-}" ] && [ -n "${LEAN:-}" ]; then cp Lasts.lean "$W/"; ( cd "$W" && LEAN_PATH="$W:$MATHLIB_LEAN_PATH" "$LEAN" Lasts.lean > Lasts.log 2>&1 ) || fail Lasts
  grep -qE 'error|sorryAx' "$W/Lasts.log" && fail "Lasts has an error or a gap"; cmp -s "$W/Lasts.log" logs/Lasts.log || fail "Lasts.log differs"; cat "$W/Lasts.log"
else say "NOT RUN (set LEAN and MATHLIB_LEAN_PATH); last result:"; cat logs/Lasts.log; fi
say "== .obl: each file, then each judgment turned over alone"
if [ -n "${OBL:-}" ]; then for f in native/Lasts5.obl native/Ring4.obl; do "$OBL" run $f > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' $f); held=0
  for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($1=="refute") sub(/^refute/,"prove"); else if($0~/covers/) sub(/^prove/,"refute"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' $f > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
  [ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail $f; say "$f: exit $r, $n judgments, $held of $n refused when turned over"; done
else say "NOT RUN (set OBL to the obelisk-lang binary)"; fi
say "== programs"
python3 -I lasts.py brute > "$W/brute.log" && cmp -s "$W/brute.log" logs/brute.log && say "brute force: as logged" || fail "brute.log differs"
python3 -I lasts.py table > "$W/table.log" && cmp -s "$W/table.log" logs/table.log && say "table: as logged" || fail "table.log differs"
( cp lasts.py plates.py "$W/"; cd "$W" && python3 -I plates.py > plates.log ) && cmp -s "$W/plates.log" logs/plates.log && cmp -s "$W/plates/lasting.svg" plates/lasting.svg && say "plate: as published" || fail "plate differs"
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

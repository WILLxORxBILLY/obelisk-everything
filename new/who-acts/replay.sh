#!/usr/bin/env bash
# One run of everything in this folder. Needs: Lean 4.15.0 (LEAN, default: lean), obelisk-lang (OBL), python3.
# Optional: MATHLIB_LEAN_PATH = the LEAN_PATH of a built Mathlib v4.15.0, for ChainRound.lean (a few seconds once Mathlib is built).
# usage: OBL=/path/to/obelisk-lang [LEAN=/path/to/lean] [MATHLIB_LEAN_PATH=...] bash replay.sh
set -uo pipefail
cd "$(dirname "$0")"; LEAN=${LEAN:-lean}; OBL=${OBL:?set OBL to the obelisk-lang binary}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean, core: $($LEAN --version | cut -c1-20)"; cp Mirror.lean "$W/"
( cd "$W" && LEAN_PATH=$W "$LEAN" Mirror.lean > Mirror.log 2>&1 ) || fail Mirror; grep -qE 'error|sorryAx' "$W/Mirror.log" && fail "Mirror has an error or a gap"
cmp -s "$W/Mirror.log" logs/Mirror.log || fail "Mirror.log differs"; say "Mirror: $(grep -c "^'" "$W/Mirror.log") theorems listed, axioms: $(grep -o 'propext\|Classical.choice\|Quot.sound\|sorryAx' "$W/Mirror.log" | sort -u | tr '\n' ' ')"
say "== Lean, Mathlib"
if [ -n "${MATHLIB_LEAN_PATH:-}" ]; then for f in ChainRound AuditChain; do cp $f.lean "$W/"; ( cd "$W" && LEAN_PATH="$W:$MATHLIB_LEAN_PATH" "$LEAN" $f.lean > $f.log 2>&1 ) || fail $f
  grep -qE 'error|sorryAx' "$W/$f.log" && fail "$f has an error or a gap"; cmp -s "$W/$f.log" logs/$f.log || fail "$f.log differs"; cat "$W/$f.log"; done
else say "NOT RUN (set MATHLIB_LEAN_PATH); last results: logs/ChainRound.log, logs/AuditChain.log"; cat logs/ChainRound.log logs/AuditChain.log; fi
say "== .obl: the file, then each judgment turned over alone"
f=native/Mirror.obl; "$OBL" run $f > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' $f); held=0
for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' $f > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
[ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail $f; say "Mirror.obl: exit $r, $n judgments, $held of $n refused when turned over"
say "== program and plate"; cp mirror.py plates.py "$W/"; mkdir -p "$W/logs"; ( cd "$W" && python3 -I mirror.py ) > "$W/logs/mirror.log" || fail mirror.py
cmp -s "$W/logs/mirror.log" logs/mirror.log || fail "mirror.log differs"; cat "$W/logs/mirror.log"
cp symcheck.py "$W/"; ( cd "$W" && python3 -I symcheck.py ) > "$W/logs/symcheck.log" || fail symcheck.py; cmp -s "$W/logs/symcheck.log" logs/symcheck.log || fail "symcheck.log differs"; cat "$W/logs/symcheck.log"
( cd "$W" && python3 -I plates.py > /dev/null ) || fail plates.py; cmp -s "$W/plates/who-acts.svg" plates/who-acts.svg || fail plate; say "the plate is what plates.py writes"
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

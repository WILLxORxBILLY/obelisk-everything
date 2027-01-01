#!/usr/bin/env bash
# One run of everything in this folder. Needs: Lean 4.15.0 (LEAN, default: lean), obelisk-lang (OBL), python3, and for the last part node with Playwright (skipped if absent or with --no-browser).
# usage: OBL=/path/to/obelisk-lang [LEAN=/path/to/lean] bash replay.sh [--no-browser]
set -uo pipefail
cd "$(dirname "$0")"; HERE=$PWD; CHECKS=$HERE/../../framework-20261223/checks; LEAN=${LEAN:-lean}; OBL=${OBL:?set OBL to the obelisk-lang binary}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean: $($LEAN --version | cut -c1-29)"
L="Worlds Past Flight Count Audit44 Happen Two Audit46"; for f in $L; do cp "$CHECKS/$f.lean" "$W/"; done; cp Closure.lean Audit47.lean "$W/" 2>/dev/null
( cd "$W"; export LEAN_PATH=$W; for f in $L Closure Audit47; do [ -f $f.lean ] || continue; "$LEAN" -o $f.olean $f.lean > $f.log 2>&1 || { echo "FAIL $f"; exit 1; }; done ) || bad=1
for f in Closure Audit47; do [ -f "$f.lean" ] || continue; grep -qE 'error|sorryAx' "$W/$f.log" && fail "$f has an error or a gap"; say "$f: $(grep -c "^'" "$W/$f.log") theorems listed, axioms: $(grep -o 'propext\|Classical.choice\|Quot.sound\|sorryAx\|Lean.ofReduceBool' "$W/$f.log" | sort -u | tr '\n' ' ')"; cmp -s "$W/$f.log" "logs/$f.log" || fail "$f.log differs"; done
say "== .obl: each file, then each judgment turned over alone"
cp -r native gen.py "$W/"; ( cd "$W" && python3 gen.py ); for f in native/*.obl; do cmp -s "$f" "$W/$f" || fail "$f is not what gen.py writes"; done
for f in native/*.obl; do
  "$OBL" run "$f" > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' "$f"); held=0
  for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($1=="refute") sub(/^refute/,"prove"); else if($0~/covers/) sub(/^prove/,"refute"); else if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' "$f" > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
  [ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail "$f"; say "$(basename "$f"): exit $r, $n judgments, $held of $n refused when turned over"
done
say "== exact replay"; cp replay.py "$W/"; ( cd "$W" && python3 replay.py ) > "$W/replay.log" || fail replay.py; cmp -s "$W/replay.log" logs/replay.log || fail "replay.log differs"; cmp -s "$W/data.json" data.json || fail "data.json differs"; cat "$W/replay.log"
say "== plates"; mkdir -p "$W/plates"; cp plates.py "$W/"; ( cd "$W" && python3 plates.py > /dev/null ); for f in plates/*.svg; do cmp -s "$f" "$W/$f" || fail "$f"; done; say "$(ls plates/*.svg | wc -l) plates are what plates.py writes"
if [ "${1:-}" != --no-browser ] && node -e "require('playwright')" 2>/dev/null; then say "== atlas"; node check_atlas.js || fail atlas; else say "== atlas: browser check skipped"; fi
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

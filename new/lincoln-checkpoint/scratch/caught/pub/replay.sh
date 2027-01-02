#!/usr/bin/env bash
# One run of everything in this folder. Needs: Lean 4.15.0 (LEAN, default: lean), obelisk-lang (OBL), python3.
# usage: OBL=/path/to/obelisk-lang [LEAN=/path/to/lean] bash replay.sh
set -uo pipefail
cd "$(dirname "$0")"; HERE=$PWD; R=$HERE/../..; LEAN=${LEAN:-lean}; OBL=${OBL:?set OBL to the obelisk-lang binary}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean: $($LEAN --version | cut -c1-20)"
M="Caught AuditCaught"; E="Sure SureOnce AuditSure Start Inside AuditInside"
C="Worlds Past Flight Count Audit44 Happen Two Audit46"; for f in $C OnlyThoseTwo; do cp "$R/framework-20261223/checks/$f.lean" "$W/"; done
cp "$R/new/primitive-closure/Closure.lean" "$R/new/primitive-closure/Audit47.lean" "$R/framework-20261223/primitive-closure/ThreeHits.lean" "$W/"; D="Own Audit48 Once AuditOnce Lead Both AuditBoth"; for f in $D; do cp "$R/new/own-past/$f.lean" "$W/"; done; for f in Queue AuditTwo Forced Part OneLine; do cp "$R/new/goes-on/$f.lean" "$W/"; done; cp "$R/new/which-class/Clock.lean" "$R/new/twins/Twins.lean" "$R/new/twins/AuditTwins.lean" "$W/"; for f in $E; do cp "$R/new/sure-of/$f.lean" "$W/"; done; cp ./*.lean "$W/"
( cd "$W"; export LEAN_PATH=$W; for f in $C Closure Audit47 ThreeHits $D OnlyThoseTwo Queue AuditTwo Forced Part OneLine Clock Twins AuditTwins $E $M; do "$LEAN" -o $f.olean $f.lean > $f.log 2>&1 || { echo "FAIL $f"; exit 1; }; done ) || bad=1
for f in $M; do grep -qE 'error|sorryAx' "$W/$f.log" && fail "$f has an error or a gap"; say "$f: $(grep -c "^'" "$W/$f.log") theorems listed, axioms: $(grep -o 'propext\|Classical.choice\|Quot.sound\|sorryAx\|Lean.ofReduceBool' "$W/$f.log" | sort -u | tr '\n' ' ')"; cmp -s "$W/$f.log" "logs/$f.log" || fail "$f.log differs"; done
say "== .obl: each file, then each judgment turned over alone"
for f in native/*.obl; do
  "$OBL" run "$f" > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' "$f"); held=0
  for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($1=="refute") sub(/^refute/,"prove"); else if($0~/covers/) sub(/^prove/,"refute"); else if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' "$f" > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
  [ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail "$f"; say "$(basename "$f"): exit $r, $n judgments, $held of $n refused when turned over"
done
say "== program"; cp replay.py plates.py "$W/"; ( cd "$W" && python3 -I replay.py ) > "$W/replay.log" || fail replay.py; cmp -s "$W/replay.log" logs/replay.log || fail "replay.log differs"; cat "$W/replay.log"
say "== plate"; ( cd "$W" && python3 -I plates.py > /dev/null ); cmp -s "$W/plates/five-sorts.svg" plates/five-sorts.svg || fail plate; say "the plate is what plates.py writes"
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

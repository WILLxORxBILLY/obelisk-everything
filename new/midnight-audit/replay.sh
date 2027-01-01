#!/usr/bin/env bash
# One run of everything in this folder. Needs: Lean 4.15.0 (LEAN, default: lean), obelisk-lang (OBL), python3.
# usage: OBL=/path/to/obelisk-lang [LEAN=/path/to/lean] bash replay.sh
set -uo pipefail
cd "$(dirname "$0")"; LEAN=${LEAN:-lean}; OBL=${OBL:?set OBL to the obelisk-lang binary}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean: $($LEAN --version | cut -c1-20)"; cp ./*.lean "$W/"
for f in Link AuditMidnight; do ( cd "$W" && LEAN_PATH=$W "$LEAN" -o $f.olean $f.lean > $f.log 2>&1 ) || fail $f; grep -qE 'error|sorryAx' "$W/$f.log" && fail "$f has an error or a gap"; cmp -s "$W/$f.log" logs/$f.log || fail "$f.log differs"; say "$f: $(grep -c "^'" "$W/$f.log") theorems listed"; done
say "== .obl: then each judgment turned over alone"
f=native/Pick.obl; "$OBL" run $f > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' $f); held=0
for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' $f > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
[ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail $f; say "Pick.obl: exit $r, $n judgments, $held of $n refused when turned over"
say "== program"; cp replay.py "$W/"; ( cd "$W" && python3 -I replay.py ) > "$W/replay.log" || fail replay.py; cmp -s "$W/replay.log" logs/replay.log || fail "replay.log differs"; cat "$W/replay.log"
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

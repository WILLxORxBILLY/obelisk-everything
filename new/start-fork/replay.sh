#!/usr/bin/env bash
# One run of everything in this folder. Needs: Lean 4.15.0 (LEAN, default: lean), obelisk-lang (OBL), python3.
# usage: OBL=/path/to/obelisk-lang [LEAN=/path/to/lean] bash replay.sh
set -uo pipefail
cd "$(dirname "$0")"; LEAN=${LEAN:-lean}; OBL=${OBL:?set OBL to the obelisk-lang binary}
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT; bad=0
say(){ echo "$1"; }; fail(){ echo "FAIL $1"; bad=1; }
say "== sources"; sha256sum -c --quiet SHA256SUMS && say "all files match SHA256SUMS" || fail "a file does not match SHA256SUMS"
say "== Lean, core: $($LEAN --version | cut -c1-20)"; cp Fork.lean "$W/"
( cd "$W" && LEAN_PATH=$W "$LEAN" Fork.lean > Fork.log 2>&1 ) || fail Fork; grep -qE 'error|sorryAx' "$W/Fork.log" && fail "Fork has an error or a gap"
cmp -s "$W/Fork.log" logs/Fork.log || fail "Fork.log differs"; say "Fork: $(grep -c "^'" "$W/Fork.log") theorems listed, axioms: $(grep -o 'propext\|Classical.choice\|Quot.sound\|sorryAx' "$W/Fork.log" | sort -u | tr '\n' ' ')"
say "== .obl: the file, then each judgment turned over alone"
f=native/Fork.obl; "$OBL" run $f > "$W/o" 2>&1; r=$?; n=$(grep -cE '^(prove|refute) ' $f); held=0
for i in $(seq "$n"); do awk -v i="$i" '/^(prove|refute) /{k++; if(k==i){ if($0~/"free"\)$/) sub(/"free"\)$/,"1)"); else if($0~/, 1\)$/) sub(/, 1\)$/,", 0)"); else sub(/, 0\)$/,", 1)")}}{print}' $f > "$W/t.obl"; "$OBL" run "$W/t.obl" > /dev/null 2>&1; [ $? -eq 2 ] && held=$((held+1)); done
[ $r -eq 0 ] && [ "$held" -eq "$n" ] || fail $f; say "Fork.obl: exit $r, $n judgments, $held of $n refused when turned over"
say "== program"; mkdir -p "$W/logs"; cp fork.py "$W/"; ( cd "$W" && python3 -I fork.py ) > "$W/logs/fork.log" || fail fork.py; cmp -s "$W/logs/fork.log" logs/fork.log || fail "fork.log differs"; cat "$W/logs/fork.log"
[ $bad -eq 0 ] && say "ALL PASS" || { say "SOMETHING FAILED"; exit 1; }

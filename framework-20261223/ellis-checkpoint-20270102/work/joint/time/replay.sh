#!/bin/bash
# Replay of run 88 (Ellis session, Jan 2, 2027). Needs bash, awk, node. No Python. About a minute.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project.
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f time_obl.awk > "$T/G15.obl"; same "$T/G15.obl" G15.obl "G15.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html laws.log speed.log travel.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-19-time.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G15.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
(node beat.mjs exact > "$T/exact.log"; node beat.mjs kinds > "$T/signs.log") &
node beat.mjs speed > "$T/speed.log" &
(node beat.mjs five > "$T/five.log"; node beat.mjs tilt > "$T/tilt.log"; node full.mjs > "$T/full.log"; node readers.mjs > "$T/readers.log"; node row.mjs > "$T/row.log") &
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp kinds.lean Time.lean Carried.lean Shares.lean Room.lean "$T/"; cd "$T"
  if [ -n "${MATHPROJ:-}" ]; then (LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g")"; export LEAN_PATH; for f in Time Carried Shares Room; do (lean $f.lean < /dev/null; echo "exit $?") > $f.log 2>&1 & done; wait) &
  else echo "skip the proofs (set MATHPROJ)"; fi
  (lean -c kinds.c kinds.lean > /dev/null < /dev/null && leanc -O3 kinds.c -o kinds.bin && { ./kinds.bin laws > laws.log; (./kinds.bin travel; ./kinds.bin rank) > travel.log; }) &
  wait
  for f in laws travel; do same $f.log "$D/$f.log" "$f.log"; done
  for f in Time Carried Shares Room; do [ -f $f.log ] && same $f.log "$D/$f.log" "$f.lean compiles, axioms as logged"; done
  cd "$D"
else echo "skip the Lean program and proofs (set LEAN_BIN)"; wait; fi
for f in exact signs speed five tilt; do same "$T/$f.log" $f.log "$f.log: gravity on the net"; done; same "$T/full.log" full.log "full.log: things and meanings"; same "$T/readers.log" readers.log "readers.log: readers as shares"; same "$T/row.log" row.log "row.log: layers made by themselves"
rm -rf "$T"; exit $fail

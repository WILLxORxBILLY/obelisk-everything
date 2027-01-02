#!/bin/bash
# Replay of run 85 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About a minute; with FULL=1 (depth 10 of sets.lean too) about two.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project.
# It uses ../ways/Ways.lean (run 81) and ../twins/Past.lean (run 83).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f place_obl.awk > "$T/G12.obl"; same "$T/G12.obl" G12.obl "G12.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html layers.log room.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-16-place.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G12.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp rows.lean sets.lean Place.lean "$T/"; cd "$T"
  # the proofs and the program side by side
  if [ -n "${MATHPROJ:-}" ] && [ -f "$D/../ways/Ways.lean" ] && [ -f "$D/../twins/Past.lean" ]; then
    (LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T"; export LEAN_PATH; cp "$D/../ways/Ways.lean" "$D/../twins/Past.lean" .
     lean -o Ways.olean Ways.lean < /dev/null > /dev/null; lean -o Past.olean Past.lean < /dev/null > /dev/null; (lean Place.lean < /dev/null; echo "exit $?") > Place.log 2>&1) &
  else echo "skip the proofs (set MATHPROJ; needs ../ways/Ways.lean and ../twins/Past.lean)"; fi
  (lean -c rows.c rows.lean > /dev/null < /dev/null && leanc -O3 rows.c -o rows.bin && { for d in 1 2 3; do (./rows.bin layers $d 12 40 > l$d; for n in 8 10 12 14; do ./rows.bin room $d $n 20; done > r$d) & done; (for n in 8 10 12 14; do ./rows.bin closed 3 $n 20 3; done; for n in 8 10 12 14 16; do ./rows.bin closed 3 $n 10 8; done) > closed.log & wait; }) &
  (lean -c sets.c sets.lean > /dev/null < /dev/null && leanc -O3 sets.c -o sets.bin && { ./sets.bin 1 10 > s1 & ./sets.bin 2 8 > s2 & ./sets.bin 3 8 > s3 & wait; }) &
  wait; cat l1 l2 l3 > layers.log; cat r1 r2 r3 > room.log; cat s1 s2 s3 > sets.log
  if [ -n "${FULL:-}" ]; then ./sets.bin 2 10 > f2 & ./sets.bin 3 10 > f3 & wait; cat f2 f3 | grep "depth 10" > sets10.log; same sets10.log "$D/sets10.log" "sets10.log"; fi
  for f in layers room closed sets; do same $f.log "$D/$f.log" "$f.log"; done
  if [ -f Place.log ]; then same Place.log "$D/Place.log" "Place.lean compiles on the files of runs 81 and 83, axioms as logged"; fi
  cd "$D"
else echo "skip the Lean program and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

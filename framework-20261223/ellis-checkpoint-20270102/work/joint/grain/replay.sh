#!/bin/bash
# Replay of run 86 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About a minute.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project.
# It uses ../ways/Ways.lean (run 81) and ../twins/Past.lean (run 83).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f grain_obl.awk > "$T/G13.obl"; same "$T/G13.obl" G13.obl "G13.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html test.log ends.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-17-grain.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G13.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp layers.lean small.lean Grain.lean "$T/"; cd "$T"
  # the proofs and the programs side by side
  if [ -n "${MATHPROJ:-}" ] && [ -f "$D/../ways/Ways.lean" ] && [ -f "$D/../twins/Past.lean" ]; then
    (LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T"; export LEAN_PATH; cp "$D/../ways/Ways.lean" "$D/../twins/Past.lean" .
     lean -o Ways.olean Ways.lean < /dev/null > /dev/null; lean -o Past.olean Past.lean < /dev/null > /dev/null; (lean Grain.lean < /dev/null; echo "exit $?") > Grain.log 2>&1) &
  else echo "skip the proofs (set MATHPROJ; needs ../ways/Ways.lean and ../twins/Past.lean)"; fi
  (lean -c layers.c layers.lean > /dev/null < /dev/null && leanc -O3 layers.c -o layers.bin && {
    (./layers.bin test 3 3 12 30; ./layers.bin test 3 3 16 4) > t3 & (./layers.bin test 1 20 12 30; ./layers.bin test 1 20 16 4) > t1 &
    (./layers.bin ends 1 5; ./layers.bin ends 3 3) > ends.log & (./layers.bin count > count.log; ./layers.bin law > law.log) & wait; }) &
  (lean -c small.c small.lean > /dev/null < /dev/null && leanc -O3 small.c -o small.bin && (./small.bin 1 4; ./small.bin 2 3; ./small.bin 3 3) > small.log) &
  wait; cat t3 t1 > test.log
  for f in test ends count law small; do same $f.log "$D/$f.log" "$f.log"; done
  if [ -f Grain.log ]; then same Grain.log "$D/Grain.log" "Grain.lean compiles on the files of runs 81 and 83, axioms as logged"; fi
  cd "$D"
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

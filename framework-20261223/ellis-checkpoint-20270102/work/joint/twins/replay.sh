#!/bin/bash
# Replay of run 83 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About a minute.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project. It uses ../ways/Ways.lean (run 81).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f twins_obl.awk > "$T/G10.obl"; same "$T/G10.obl" G10.obl "G10.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html twins.log many.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-14-past.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G10.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp twins.lean many.lean Past.lean "$T/"; cd "$T"
  for p in twins many; do (lean -c $p.c $p.lean > /dev/null < /dev/null && leanc -O3 $p.c -o $p.bin) & done; wait
  ./twins.bin 0 > t0 & ./twins.bin 1 > t1 & ./twins.bin bound > bound.log & (./many.bin 0; ./many.bin 1; ./many.bin 2) > many.log & wait; cat t0 t1 > twins.log
  for f in twins bound many; do same $f.log "$D/$f.log" "$f.log"; done
  if [ -n "${MATHPROJ:-}" ] && [ -f "$D/../ways/Ways.lean" ]; then export LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T"; cp "$D/../ways/Ways.lean" .; lean -o Ways.olean Ways.lean < /dev/null > /dev/null; (lean Past.lean < /dev/null; echo "exit $?") > Past.log 2>&1; same Past.log "$D/Past.log" "Past.lean compiles on run 81's file, axioms as logged"; else echo "skip the proofs (set MATHPROJ; needs ../ways/Ways.lean)"; fi
  cd "$D"
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

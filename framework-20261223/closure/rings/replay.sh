#!/bin/bash
# Replay of run 82 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About a minute and a half.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project. It uses ../ways/Ways.lean (run 81).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
fig() { awk '{while(match($0,/-?[0-9]+(\.[0-9]+)?/)){printf "%.4g ",substr($0,RSTART,RLENGTH);$0=substr($0,RSTART+RLENGTH)}print ""}' "$1"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f rings_obl.awk > "$T/G9.obl"; same "$T/G9.obl" G9.obl "G9.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-13-ring.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G9.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp netrings.lean sheets.lean weigh.lean Rings.lean "$T/"; cd "$T"
  for p in netrings sheets weigh; do (lean -c $p.c $p.lean > /dev/null < /dev/null && leanc -O3 $p.c -o $p.bin) & done; wait
  (./netrings.bin 4 4 4; ./netrings.bin 6 4 4) > netrings.log & ./sheets.bin > sheets.log & ./weigh.bin > weigh.log & wait
  same netrings.log "$D/netrings.log" "netrings.log"; same sheets.log "$D/sheets.log" "sheets.log"; fig weigh.log > a; fig "$D/weigh.log" > b; same a b "weigh.log, to four figures"
  if [ -n "${MATHPROJ:-}" ] && [ -f "$D/../ways/Ways.lean" ]; then export LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T"; cp "$D/../ways/Ways.lean" .; lean -o Ways.olean Ways.lean < /dev/null > /dev/null; (lean Rings.lean < /dev/null; echo "exit $?") > Rings.log 2>&1; same Rings.log "$D/Rings.log" "Rings.lean compiles on run 81's file, axioms as logged"; else echo "skip the proofs (set MATHPROJ; needs ../ways/Ways.lean)"; fi
  cd "$D"
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

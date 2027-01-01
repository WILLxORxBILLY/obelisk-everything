#!/bin/bash
# Replay of run 87 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About a minute and a half.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project.
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f forced_obl.awk > "$T/G14.obl"; same "$T/G14.obl" G14.obl "G14.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html wave.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-18-forced.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G14.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
node angles.mjs > "$T/angles.log" & A=$!
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp laws.lean Forced.lean "$T/"; cd "$T"
  if [ -n "${MATHPROJ:-}" ]; then (LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g")"; export LEAN_PATH; (lean Forced.lean < /dev/null; echo "exit $?") > Forced.log 2>&1) &
  else echo "skip the proofs (set MATHPROJ)"; fi
  (lean -c laws.c laws.lean > /dev/null < /dev/null && leanc -O3 laws.c -o laws.bin && {
    (for d in 2 3 4 5; do ./laws.bin own $d; done) > own.log &
    (for d in 2 3 4 5; do ./laws.bin plain $d; done > plain.log; for d in 2 3 4 5; do ./laws.bin wave $d; done > wave.log; ./laws.bin sum > sum.log; ./laws.bin change 3 > c3; ./laws.bin change 4 > c4) &
    (./laws.bin uneven 3 3 1; ./laws.bin uneven 3 3 101; ./laws.bin uneven 4 3 1; ./laws.bin uneven 4 3 2; ./laws.bin uneven 4 4 3; ./laws.bin uneven 4 3 101) > uneven.log & wait; cat c3 c4 > change.log; }) &
  wait
  for f in plain wave sum change uneven own; do same $f.log "$D/$f.log" "$f.log"; done
  if [ -f Forced.log ]; then same Forced.log "$D/Forced.log" "Forced.lean compiles, axioms as logged"; fi
  cd "$D"
else echo "skip the Lean program and proofs (set LEAN_BIN)"; wait $A; fi
same "$T/angles.log" angles.log "angles.log: Regge's law by plain angles"
rm -rf "$T"; exit $fail

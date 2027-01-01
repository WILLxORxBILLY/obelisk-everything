#!/bin/bash
# Replay of "What stays told?" (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; FULL=1 also reruns the three-cut waves (about 20 minutes)
# The page check needs the node package playwright.
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
for R in 6 8; do awk -v R=$R -f makers_obl.awk > "$T/G$R.obl"; same "$T/G$R.obl" obl/G$R.obl "G$R.obl rebuilt byte for byte"; done
( awk -v R=8 -v ACT="32 64" -v P=3 -f makers.awk; awk -v R=6 -v ACT="32 16" -v P=7 -f makers.awk ) | sort > "$T/makers"; same "$T/makers" makers.log "makers.log"
awk -f phases.awk phases.tsv > "$T/phases"; same "$T/phases" phases.log "phases.log: the 512 starts"
mkdir "$T/all"; for s in 1 2 3 4; do cat runs/run_$s $([ -f runs/run3_$s ] && echo runs/run3_$s) > "$T/all/all_$s"; done; ( cd "$T/all" && awk -f "$D/prices.awk" all_? ) > "$T/prices"; same "$T/prices" prices.log "prices.log from the run files"
mkdir "$T/p"; cp -r runs plates.mjs atlas.src.html build_atlas.mjs "$T/p/"; ( cd "$T/p" && node plates.mjs > /dev/null && node build_atlas.mjs ); for f in data.json atlas.html PLATE-1-price.svg PLATE-2-reply.svg PLATE-3-gaps.svg PLATE-4-makers.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_atlas.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then for F in obl/*.obl; do
  "$OBL" run "$F" > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || { bad "$F not satisfied"; continue; }
  n=$(grep -cE '^(prove|refute) ' "$F"); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' "$F" > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; done
else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited
  cp reply.lean cost.lean Told.lean Contact.lean "$T/"; ( cd "$T" && lean -c r.c reply.lean > /dev/null && leanc -O3 r.c -o reply.bin && lean -c c.c cost.lean > /dev/null && leanc -O3 c.c -o cost.bin ) || bad "the programs do not build"
  ( echo "rule(beat^n) cuts third two-thirds one two"; for n in 0 1 2 3; do for J in 1 2 3 4 5; do "$T/reply.bin" $n $J 8; done; done ) > "$T/reply"; same "$T/reply" runs/reply.txt "runs/reply.txt"
  for s in 1 2 3 4; do ( for J in 0 1 2; do "$T/cost.bin" price $J $s 10; done > "$T/run_$s" ) & done; wait; for s in 1 2 3 4; do same "$T/run_$s" runs/run_$s "runs/run_$s (no, one and two cuts)"; done
  if [ -n "${FULL:-}" ]; then for s in 1 2 3; do "$T/cost.bin" price 3 $s 3 > "$T/run3_$s" & done; wait; for s in 1 2 3; do same "$T/run3_$s" runs/run3_$s "runs/run3_$s (three cuts)"; done; else echo "skip the three-cut runs (set FULL=1)"; fi
  if [ -n "${MATHPROJ:-}" ]; then for f in Told Contact; do ( cd "$MATHPROJ" && lake env lean "$D/$f.lean"; echo "exit $?" ) > "$T/$f.log" 2>&1; same "$T/$f.log" $f.log "$f.lean compiles, axioms as logged"; done; else echo "skip the proofs (set MATHPROJ)"; fi
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

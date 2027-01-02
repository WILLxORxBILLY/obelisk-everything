#!/bin/bash
# Replay of run 76 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; FULL=1 also reruns the large net (about 6 minutes on 4 cores)
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
add() { cat "$@" | awk '/^r/{k=$2" "$3" "$4; if(!(k in s)){o[++n]=k} s[k]+=$5} END{for(i=1;i<=n;i++)printf "r %s %.6f\n",o[i],s[o[i]]}'; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f idle_obl.awk > "$T/G1.obl"; same "$T/G1.obl" G1.obl "G1.obl rebuilt byte for byte"
awk -f reach.awk runs/reach_48_24 > "$T/reach.log"; same "$T/reach.log" reach.log "reach.log from the run file"
mkdir "$T/p"; cp -r runs page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs); for f in data.json atlas.html PLATE-5-reach.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G1.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp reach.lean Near.lean "$T/"
  (cd "$T" && lean -c r.c reach.lean > /dev/null && leanc -O3 r.c -o reach.bin) || bad "reach.lean does not build"
  for p in 0 1 2 3; do "$T/reach.bin" 16 8 $p 4 > "$T/q$p" & done; wait; add "$T/q0" "$T/q1" "$T/q2" "$T/q3" > "$T/small"; same "$T/small" runs/reach_16_8 "runs/reach_16_8"
  if [ -n "${FULL:-}" ]; then for p in 0 1 2 3; do "$T/reach.bin" 48 24 $p 4 > "$T/b$p" & done; wait; add "$T/b0" "$T/b1" "$T/b2" "$T/b3" > "$T/big"; same "$T/big" runs/reach_48_24 "runs/reach_48_24"; else echo "skip the large net (set FULL=1)"; fi
  if [ -n "${MATHPROJ:-}" ]; then (cd "$MATHPROJ" && lake env lean "$D/Near.lean"; echo "exit $?") > "$T/Near.log" 2>&1; same "$T/Near.log" Near.log "Near.lean compiles, axioms as logged"; else echo "skip the proofs (set MATHPROJ)"; fi
else echo "skip the Lean program and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

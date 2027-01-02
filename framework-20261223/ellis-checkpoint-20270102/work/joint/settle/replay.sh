#!/bin/bash
# Replay of run 79 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. About 4 minutes with everything set.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; FULL=1 also runs all 48 cases (about 12 minutes on 3 cores) and all costs (about 12 minutes)
# It uses ../near-rule/NearNet.lean (run 77) and ../../checks/EllisSpeed.lean (run 15).
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
# numbers to four figures, without the small ones that are only rounding
fig() { awk '{while(match($0,/-?[0-9]+(\.[0-9]+)?(e-9)?/)){x=substr($0,RSTART,RLENGTH);if(x!~/e-9/)printf "%.4g ",x;$0=substr($0,RSTART+RLENGTH)}print ""}' "$1"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f settle_obl.awk > "$T/G4.obl"; same "$T/G4.obl" G4.obl "G4.obl rebuilt byte for byte"
mkdir "$T/p"; cp -r runs page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in data.json atlas.html PLATE-9-ends.svg PLATE-10-who.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G4.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; mkdir "$T/l"; cp *.lean "$T/l/"; cd "$T/l"
  for p in who try bend blind; do (lean -c $p.c $p.lean > /dev/null < /dev/null && leanc -O3 $p.c -o $p.bin) & done; wait; for p in who try bend blind; do [ -x $p.bin ] || bad "$p.lean does not build"; done
  ./blind.bin 1 0 0 1 e > /dev/null; ./blind.bin 1 1 0 1 f > /dev/null; cmp -s e "$D/runs/bend_edge" && cmp -s f "$D/runs/bend_face" && ok "the two bent nets, found again" || bad "bent nets"
  printf '1000\n1222\n1919\n1991\n' | xargs -P 4 -I{} bash -c './who.bin {} 1 > m{}'; ./who.bin 1099 1 r1099 > m1099 & ./who.bin 0 0 r0 > /dev/null & wait; n=0; for c in 1000 1222 1919 1991 1099; do grep -qxF "$(cat m$c)" "$D/runs/map" && n=$((n+1)); done; [ $n = 5 ] && ok "five of the 48 cases, as in runs/map" || bad "cases: $n of 5"
  cmp -s r1099 "$D/runs/rule_1099" && cmp -s r0 "$D/runs/rule_1000_bends_flat" && ok "the two rules, found again" || bad "rules"
  (./try.bin "$D/runs/rule_1099" 1099 4 2 2 1 0 0 1 & ./try.bin "$D/runs/rule_1000_bends_flat" 0 4 2 2 1 0 0 1 & wait) | sed 's/^rule [^ ]*\///' | sort > try.log; fig try.log > a; fig "$D/runs/try.log" > b; same a b "the rules checked on a whole net (runs/try.log)"
  for p in 0 1 2; do ./bend.bin $p 3 > b$p & done; wait; cat b0 b1 b2 > acts; same acts "$D/runs/acts" "who knows a bend (runs/acts)"
  if [ -n "${FULL:-}" ]; then (lean -c c.c cheap.lean > /dev/null && leanc -O3 c.c -o cheap.bin) || bad "cheap.lean does not build"
    for a in 0 2 9; do for b in 0 1 2 9; do for c in 0 1 2 9; do echo 1$a$b$c; done; done; done | xargs -P 3 -I{} bash -c './who.bin {} 1 > m{}'; cat $(for a in 0 2 9; do for b in 0 1 2 9; do for c in 0 1 2 9; do echo m1$a$b$c; done; done; done) > map; same map "$D/runs/map" "all 48 cases"
    for c in 1099 7 8; do (./who.bin $c 1 x$c all$c > /dev/null; ./cheap.bin all$c $c 4,4,4,99,0,0,1 / 4,4,4,99,0,0,2 4,2,2,1,0,0,1 4,2,2,1,0,0,2 4,4,2,1,1,0,1 12,2,2,1,0,0,1 > c$c) & done; wait; for c in 1099 7 8; do fig c$c > a; fig "$D/runs/cost_$c" > b; same a b "cost_$c, to four figures"; done
  else echo "skip all 48 cases and the costs (set FULL=1)"; fi
  if [ -n "${MATHPROJ:-}" ] && [ -f "$D/../near-rule/NearNet.lean" ] && [ -f "$D/../../checks/EllisSpeed.lean" ]; then export LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T/l"
    cp "$D/../near-rule/NearNet.lean" .; cp "$D/../../checks/EllisSpeed.lean" Speed.lean; lean -o NearNet.olean NearNet.lean < /dev/null > /dev/null; lean -o Speed.olean Speed.lean < /dev/null > /dev/null; (lean Settle.lean < /dev/null; echo "exit $?") > Settle.log 2>&1; same Settle.log "$D/Settle.log" "Settle.lean compiles, axioms as logged"; else echo "skip the proofs (set MATHPROJ; needs run 77's NearNet.lean and run 15's EllisSpeed.lean)"; fi
  cd "$D"
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

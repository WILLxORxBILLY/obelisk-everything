#!/bin/bash
# Replay of run 77 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; FULL=1 also reruns the cut with one tick in slices (about 15 minutes on 3 cores)
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f mend_obl.awk > "$T/G2.obl"; same "$T/G2.obl" G2.obl "G2.obl rebuilt byte for byte"
mkdir "$T/p"; cp -r runs patches page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs); for f in data.json atlas.html PLATE-6-patch.svg PLATE-7-price.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G2.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; mkdir "$T/l"; cp *.lean kinds "$T/l/"; cd "$T/l"
  for p in patch rule price maps slice; do (lean -c $p.c $p.lean > /dev/null && leanc -O3 $p.c -o $p.bin) || bad "$p.lean does not build"; done
  mkdir new; while IFS=: read -r p a b c; do ./patch.bin $a $b $c $p 1 0 new/p_${p}_${a}_${b}_$c 1 > /dev/null; done < kinds; n=0; for f in new/p_*; do cmp -s $f "$D/patches/$(basename $f)" && n=$((n+1)); done; [ $n = 12 ] && ok "the 12 patches, found again" || bad "patches: $n of 12"
  ./patch.bin 1 0 0 0 0 0 new/none 1 | grep -q "cannot be had: 4" && ok "with nothing beside the old link there is no patch" || bad "control"
  ./rule.bin "$D/patches" > rule.log; same rule.log "$D/rule.log" "rule.log: the whole rule in true fractions"
  ls "$D"/runs/price_* | xargs -n1 basename | xargs -P 4 -I{} bash -c 'f={}; a=${f#price_}; ./price.bin ${a//_/ } > $f'; n=0; for f in price_*; do case $f in price.*) ;; *) awk '{while(match($0,/-?[0-9]+\.[0-9]+(e-9)?/)){x=substr($0,RSTART,RLENGTH);if(x!~/e-9/)printf "%.5g ",x;$0=substr($0,RSTART+RLENGTH)}print ""}' $f > a; awk '{while(match($0,/-?[0-9]+\.[0-9]+(e-9)?/)){x=substr($0,RSTART,RLENGTH);if(x!~/e-9/)printf "%.5g ",x;$0=substr($0,RSTART+RLENGTH)}print ""}' "$D/runs/$f" > b; cmp -s a b && n=$((n+1));; esac; done; [ $n = 16 ] && ok "the 16 price runs, to 5 figures" || bad "price runs: $n of 16"
  if [ -n "${FULL:-}" ]; then mkdir l8 l8b tab; for p in 0 1 2; do ./maps.bin 8 $p 3 l8 13 29 > /dev/null & done; wait; for p in 0 1 2; do ./maps.bin 8 $p 3 l8b 37 8 > /dev/null & done; wait
    awk '/^l8/{split($0,w," ");d=w[1];s=w[3]+0;match($0,/reach [0-9.]+/);r=substr($0,RSTART+6,RLENGTH-6)*100;printf "%s %d %d %d\n",d,(d=="l8"?13:37),s,r}' "$D/runs/slices" > jobs; xargs -P 3 -L1 bash -c './slice.bin $0 8 $1 $2 $3 > tab/$0_$2_$3' < jobs
    awk '/^l8/{split($0,w," ");d=w[1];s=w[3]+0;match($0,/reach [0-9.]+/);r=substr($0,RSTART+6,RLENGTH-6)*100;k=d"_"s"_"r} /in all/{print k}' "$D/runs/slices" | while read -r k; do grep -q "in all" tab/$k || echo no; done | grep -q no && bad "slices" || { cat tab/l8* | grep "in all" | awk '{match($0,/left [0-9.]+/);l=substr($0,RSTART+5,RLENGTH-5)+0;print (l>1000?"no":"yes"),sprintf("%.3f",l>1000?0:$NF)}' > a; grep "in all" "$D/runs/slices" | awk '{match($0,/left [0-9.]+/);l=substr($0,RSTART+5,RLENGTH-5)+0;print (l>1000?"no":"yes"),sprintf("%.3f",l>1000?0:$NF)}' > b; same a b "the slices with one tick"; }; else echo "skip the slices with one tick (set FULL=1)"; fi
  if [ -n "${MATHPROJ:-}" ]; then export LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T/l"
    lean -o NearNet.olean NearNet.lean && for m in A B C; do lean -o Near$m.olean Near$m.lean & done; wait; (lean NearRule.lean; echo "exit $?") > NearRule.log 2>&1; same NearRule.log "$D/NearRule.log" "NearRule.lean compiles, axioms as logged"
    (lean Patch.lean; echo "exit $?") > Patch.log 2>&1; same Patch.log "$D/Patch.log" "Patch.lean compiles, axioms as logged"; else echo "skip the proofs (set MATHPROJ)"; fi
  cd "$D"
else echo "skip the Lean programs and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail

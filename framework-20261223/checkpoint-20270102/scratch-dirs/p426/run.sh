#!/bin/bash
S=/tmp/claude-0/s/264500764425/scratchpad; R=$S/p426; B=$S/lean/lean-4.15.0-linux/bin; ML=$S/mathproj/mathlib; OBL=$S/work/oblbuild/rust/target/release/obelisk-lang
export OPENBLAS_NUM_THREADS=1
cd $R
# scans
for f in AgreeBushScan AskingScan AskingSides AskingStarts BetweenScan BushScan EachWithEachScan PortAskingScan TakeInScan TwoAlikeScan; do echo $f; done | xargs -P 2 -I{} sh -c 'cd '"$R"' && timeout 1500 python3 {}.py > {}.out 2>&1; if cmp -s {}.out {}.log; then echo "SCAN ok   {}"; else echo "SCAN DIFF {}"; fi' > scans.result
# lean
for f in Asking Between EachWithEach PortAsking TakeIn TwoAlike; do cp /home/user/obelisk-everything/framework-20261223/checks/$f.lean $ML/P$f.lean; done
for f in Asking Between EachWithEach PortAsking TakeIn TwoAlike; do echo $f; done | xargs -P 2 -I{} sh -c 'cd '"$ML"' && PATH='"$B"':$PATH timeout 1500 lake env lean P{}.lean > '"$R"'/{}.leanout 2>&1; sed "s/P{}/{}/g" '"$R"'/{}.leanout > '"$R"'/{}.leanout2; if diff -q '"$R"'/{}.leanout2 /home/user/obelisk-everything/framework-20261223/checks/{}.log >/dev/null; then echo "LEAN ok   {}"; else echo "LEAN DIFF {}"; fi' > lean.result
# obl with flips
for F in obl/s438_an_asking.obl obl/s438_least_start.obl obl/s450_two_alike.obl; do
  $OBL run $F > o.json 2>&1; sat=$(grep -c '"all_satisfied": *true' o.json)
  n=$(grep -cE '^(prove|refute) ' $F); b=0
  for k in $(seq 1 $n); do awk -v k=$k '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > flip.obl; $OBL run flip.obl > f.json 2>/dev/null; [ "$(grep -o '"satisfied": *false' f.json | wc -l)" = 1 ] && ! grep -q -i parse f.json || b=$((b+1)); done
  echo "OBL $F: all_satisfied=$sat judgments=$n bad_flips=$b"
done > obl.result
echo DONE > done.flag

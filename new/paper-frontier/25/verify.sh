#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${LEAN36:?absolute path to Lean 4.36.0}"
: "${NODE_PATH:?absolute path to npm dependencies}"
t=$(mktemp -d)
mkdir "$t/25"
export TMPDIR="$t/25" OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS="${OMP_NUM_THREADS:-4}"
echo "Scratch $t"
if test -f SHA256SUMS; then sha256sum --quiet -c SHA256SUMS; fi
(cd ..;python3 -I audit.py)
for n in 20 21 24;do ln -s "$(realpath ../$n)" "$t/$n";done
cp *.py *.json *.txt index.in scene.js "$t/25/"
checkcpp(){
 local src="$1" dst="$2"
 g++ -std=c++17 -fopenmp -O3 -march=native "$src.cpp" -o "$t/$dst"
}
if [[ "${NATIVE:-1}" = 1 ]];then
 (python3 -I native.py && python3 -I live/native.py) >"$t/native.log" 2>&1 &
 pid=$!
fi
for x in Price Guard Sharp Read Fuse;do
 "$LEAN36" -DwarningAsError=true "$x.lean" | diff -u "${x,,}.log" -
done
if grep -E 'sorryAx|error:' *.log live/*.log;then exit 1;fi
python3 intervals.py |diff -u Price.lean -
python3 cases.py |diff -u cases.json -
python3 guards.py |diff -u Guard.lean -
python3 enhance.py |diff -u enhanced.cpp -
python3 word.py |diff -u Trial.obl -
python3 emit.py |diff -u live/Live.obl -
python3 inventory.py |diff -u inventory.txt -
python3 geometry.py |diff -u geometry.json -
python3 map.py |diff -u map.svg -
bash controls.sh "$t"|diff -u controls.txt -
for x in memory roc rotate design rigidity;do
 (cd "$t/25"; python3 "$x.py")|diff -u "$x.txt" -
done
for x in memory tree;do cmp "$t/25/$x.json" "$x.json";done
(cd "$t/25";python3 bundle.py;python3 browser.py .)|diff -u browser.log -
for f in atlas.html matrix.svg cases.svg layers.svg memory.svg route.svg roc.svg design.svg join.svg;do cmp "$t/25/$f" "$f";done
python3 cad.py "$t/replay.step"|diff -u cad.txt -
for x in cap six seven eight twins menu fixed;do checkcpp "$x" "$x";done
"$t/twins" |diff -u twins.txt -
for n in 25 27;do
 for x in cap six;do "$t/$x" "$n"|diff -u "$x$n.txt" -;done
done
for x in seven eight;do "$t/$x" 27 | diff -u "${x}27.txt" -;done
"$t/menu" <six27.txt|diff -u menu.txt -
sed -n '3p' ../20/trees.txt |awk '{print $5}'|"$t/fixed"|diff -u fixed.txt -
if [[ "${NATIVE:-1}" = 1 ]];then
 wait "$pid" || { tail "$t/native.log";exit 1; }
 grep -E 'certificate statements|inverted judgments' "$t/native.log"
fi
if [[ "${CENSUS:-0}" = 1 ]];then
 : "${GENG:?absolute path to nauty 2.8.9 geng}"
 for x in short fill token dense;do checkcpp "$x" "$x";done
 for n in 7 8 9 10;do
   "$GENG" -cq "$n"|"$t/short" >"$t/loss" 2>"$t/hist"
   diff -u "short$n.txt" "$t/hist"
   if [[ "$n" = 7 ]];then test ! -s "$t/loss"
   else "$t/fill" <"$t/loss" |diff -u "fill$n.txt" -
   fi
 done
 for n in 11 12;do
   python3 tokens.py "$n"|"$t/token" >"$t/other" 2>"$t/hist"
   diff -u "token$n.txt" "$t/hist"
   if [[ "$n" = 11 ]];then diff -u cycle.txt "$t/other";else test ! -s "$t/other";fi
 done
 for j in 0 1;do
   "$GENG" -cq 11 16:55 "$j/2"|"$t/dense" >"$t/rare" 2>"$t/hist"
   diff -u "dense$j.txt" "$t/hist"
   diff -u "rare$j.txt" "$t/rare"
 done
 checkcpp ../20/pairs pairs
 checkcpp ../20/tree tree
 awk '$3>165' ../20/rare20|"$t/pairs" 165|diff -u sparse.txt -
 cat rare?.txt|"$t/pairs" 165|diff -u paired.txt -
 awk '$3==165' ../20/rare20 sparse.txt paired.txt|"$t/pairs" 163|diff -u tight.txt -
 echo 'J?AEB?oEEC?'|"$t/tree"|diff -u extra.txt -
fi
if [[ "${SCHEDULE:-0}" = 1 ]];then
 for spec in "anchor 163 4 27" "perfect 163 10 27" "perfect 167 10 27" "enhanced 167 4 27" "exact 159 10 26" "exact 161 10 26" "full 159 19 23" "mixed 159 1 26" "round 159 10 26";do
   read -r x b lo hi <<<"$spec"
   checkcpp "$x" rounds
   "$t/rounds" "$b" "$lo" "$hi" |diff -u "$x$b.txt" -
 done
fi
if [[ "${JOINS:-0}" = 1 ]];then
 for x in wave join fused;do checkcpp "$x" "$x";done
 mkdir "$t/137" "$t/139"
 "$t/wave" 139 "$t/139/" "$t/137/"|diff -u wave.txt -
 for n in 137 139;do
   for x in join fused;do "$t/$x" "$n" "$t/$n/"|diff -u "join$n.txt" -;done
 done
fi
if [[ "${DEEP:-0}" = 1 ]];then
 checkcpp deep deep
 checkcpp fused fused
 mkdir "$t/143"
 "$t/deep" 143 "$t/143/" |diff -u deep.txt -
 "$t/fused" 143 "$t/143/" |diff -u fused143.txt -
fi
echo 'Selected CP25 checks passed'

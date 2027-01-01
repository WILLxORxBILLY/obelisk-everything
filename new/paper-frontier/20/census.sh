#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${GENG:?path to nauty 2.8.9 geng}"
t=$(mktemp -d)
for f in sparse seed pairs tree slide period; do
    g++ -std=c++17 -march=native -O3 "$f.cpp" -o "$t/$f"
done
"$GENG" -cq 11 10:15 >"$t/graphs"
"$t/seed" <"$t/graphs" >"$t/loss" 2>"$t/seeds"
diff -q loss.txt "$t/loss"
diff -q seeds.txt "$t/seeds"
"$t/sparse" 95 <"$t/graphs" >"$t/rare" 2>"$t/hist"
diff -q hist20 "$t/hist"
diff -q rare20 "$t/rare"
awk '$3>169' rare20 | "$t/pairs" 169 | diff -q top.txt -
LC_ALL=C sort -k3nr rare20 >"$t/sorted"
head -6 "$t/sorted" | "$t/pairs" 0 | diff -q paired.txt -
echo "Sparse screen and paired recovery passed"
"$t/tree" <cases.txt |diff -q trees.txt -
"$t/slide" 600000 <trees.txt |diff -q slides.txt -
(head -2 cases.txt;tail -1 cases.txt) | "$t/period" 21 |diff -q periods.txt -
sed -n '3p' cases.txt | "$t/period" 25 |diff -q p25.txt -
if [[ "${LONG:-0}" == 1 ]];then "$t/period" 21 <cases.txt |diff -q powers.txt -;fi
echo "Transport trees, slides and power witnesses passed"

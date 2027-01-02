#!/bin/bash
# brings the addition on edge and face links into the report folder and makes its logs
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/reader" || exit 1
perl -0pi ../w84/fix8.pl README.md replay.sh ../w84/weigh2.txt "$W/SHARED.md" || exit 1
cp ../w84/Reader4.lean Reader.lean
cp ../w84/count4.lean count.lean
sed -i 's/^   count\.bin gap 8 10 12 14 :/   count.bin kinds 8 10 12 : rings of four against rings of six.\n   count.bin gap 8 10 12 14 :/' count.lean
cat ../w82/head.txt ../w82/netpart.txt ../w84/weigh2.txt > edgeface.lean
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
ulimit -s unlimited
cd ../w84 || exit 1
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
 (lean ../reader/Reader.lean < /dev/null; echo "exit $?") > Reader5.log 2>&1) &
cp ../reader/edgeface.lean ../reader/count.lean .
(lean -c k5.c edgeface.lean < /dev/null 2>&1 | grep -A6 error | head; leanc -O3 k5.c -o edgeface.bin; for k in 0 1 2; do ./edgeface.bin $k > e$k & done; wait; cat e0 e1 e2 > ../reader/edgeface.log) &
(lean -c k4.c count.lean < /dev/null 2>&1 | grep -A6 error | head; leanc -O3 k4.c -o count4.bin; ./count4.bin kinds 8 10 12 > ../reader/kinds.log) &
wait
tail -4 Reader5.log
cut -c1-200 ../reader/edgeface.log ../reader/kinds.log

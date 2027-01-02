#!/bin/bash
# the attack on the grain: how many things join near ends? Proofs, both programs, side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w86" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
cp Grain.lean Grain0.lean
awk -v f=short.txt -f put.awk Grain0.lean > Grain.lean
bash lean1.sh > lean1.out &
perl -0p fix1.pl grain.lean > grain2.lean || exit 1
ulimit -s unlimited
(lean -c kg.c grain2.lean < /dev/null 2>&1 | grep -A6 error | head -40
 leanc -O3 kg.c -o grain2.bin || exit 1
 (timeout 50 ./grain2.bin ends 1 5; timeout 50 ./grain2.bin ends 3 3) > ends.log &
 (timeout 30 ./grain2.bin test 3 3 12 30; timeout 40 ./grain2.bin test 3 3 16 4) > t3.log &
 (timeout 30 ./grain2.bin test 1 20 12 30; timeout 40 ./grain2.bin test 1 20 16 4) > t1.log &
 wait) &
(lean -c km.c small.lean < /dev/null 2>&1 | grep -A6 error | head -30
 leanc -O3 km.c -o small.bin || exit 1
 (timeout 60 ./small.bin 1 4; timeout 60 ./small.bin 2 3; timeout 60 ./small.bin 3 3) > small.log) &
wait
tail -3 lean1.out
grep -A12 error lean1.out | head -40
cat ends.log small.log
cut -c1-420 t3.log t1.log | grep "depth [123],"

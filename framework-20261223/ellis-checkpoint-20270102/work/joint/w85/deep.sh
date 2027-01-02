#!/bin/bash
# depth 10 in two and three directions, with a smaller pool at the last two layers
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
sed -i 's/let size := #\[4000, 4000, 4000, 4000, 3000, 1500, 600, 240, 100, 50\]\.getD (n-1) 40/let size := (if D == 1 then #[4000, 4000, 4000, 4000, 3000, 1500, 600, 240, 100, 50] else #[4000, 4000, 4000, 4000, 3000, 1500, 600, 240, 40, 14]).getD (n-1) 14/' sets.lean
lean -c ks.c sets.lean < /dev/null 2>&1 | grep -A6 error | head -30
leanc -O3 ks.c -o sets.bin || exit 1
ulimit -s unlimited
timeout 100 ./sets.bin 1 10 > s1.log &
timeout 100 ./sets.bin 2 10 > s2.log &
timeout 100 ./sets.bin 3 10 > s3.log &
wait
cat s1.log s2.log s3.log | grep "depth 8\|depth 10"

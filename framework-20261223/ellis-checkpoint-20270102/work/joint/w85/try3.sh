#!/bin/bash
# the other kind of start: places, not links. One, two and three directions side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c ks.c sets.lean < /dev/null 2>&1 | grep -A6 error | head -30
leanc -O3 ks.c -o sets.bin || exit 1
ulimit -s unlimited
(time timeout 80 ./sets.bin 1 10) > s1.log 2>&1 &
(time timeout 80 ./sets.bin 2 8) > s2.log 2>&1 &
(time timeout 80 ./sets.bin 3 8) > s3.log 2>&1 &
wait
cat s1.log s2.log s3.log | grep -v "^user\|^sys\|^$"

#!/bin/bash
# the program of run 85 for one, two and three directions, parts side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c kp.c place2.lean < /dev/null 2>&1 | grep -A6 error | head -30
leanc -O3 kp.c -o rows.bin || exit 1
ulimit -s unlimited
for d in 1 2 3; do
  (timeout 60 ./rows.bin layers $d 12 40 > lay$d.log; for n in 8 10 12 14; do timeout 60 ./rows.bin room $d $n 20; done > room$d.log) &
done
wait
cat lay1.log lay3.log room1.log room2.log room3.log

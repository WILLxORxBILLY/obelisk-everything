#!/bin/bash
# compiles the proofs and the program of run 85 and runs the parts side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
 timeout 90 lean Place.lean < /dev/null 2>&1 | cut -c1-600 > lean.log) &
(lean -c kp.c place.lean < /dev/null 2>&1 | grep -A6 error | head -30
 leanc -O3 kp.c -o rows.bin || exit 1
 ulimit -s unlimited
 timeout 60 ./rows.bin count > count.log &
 timeout 60 ./rows.bin 8 300 > r8.log &
 timeout 60 ./rows.bin 12 20 > r12.log &
 wait) &
wait
head -70 lean.log
cat count.log r8.log r12.log

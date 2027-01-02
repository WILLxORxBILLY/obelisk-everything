#!/bin/bash
# checks the two changed files of run 82: the proof and the net program
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w83" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w83/lo"
export LEAN_PATH
ulimit -s unlimited
(lean Rings2.lean < /dev/null; echo "exit $?") > Rings2.log 2>&1 &
(lean -c kn.c netrings2.lean < /dev/null && leanc -O3 kn.c -o netrings.bin && (timeout 50 ./netrings.bin 4 4 4; timeout 50 ./netrings.bin 6 4 4)) > netrings2.log 2>&1 &
wait
cat Rings2.log
cut -c1-400 netrings2.log | head -30

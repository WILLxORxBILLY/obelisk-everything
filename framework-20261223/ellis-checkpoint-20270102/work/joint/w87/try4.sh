#!/bin/bash
# a number for each place; and the proofs. Side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Forced.lean < /dev/null; echo "exit $?") > Forced.log 2>&1) &
(perl -0p fix2.pl laws3.lean > laws4.lean || exit 1
 lean -c kl4.c laws4.lean < /dev/null > comp4.log 2>&1 || { head -40 comp4.log; exit 1; }
 leanc -O3 kl4.c -o laws4.bin || exit 1
 ulimit -s unlimited
 timeout 60 ./laws4.bin sum > sum.log 2>&1) &
wait
cut -c1-600 Forced.log | head -90
cat sum.log

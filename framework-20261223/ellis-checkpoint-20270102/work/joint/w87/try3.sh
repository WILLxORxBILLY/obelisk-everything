#!/bin/bash
# one place, one law? And is it the law of Regge, by plain angles?
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
perl -0p fix1.pl laws2.lean > laws3.lean || exit 1
lean -c kl3.c laws3.lean < /dev/null > comp.log 2>&1 || { head -40 comp.log; exit 1; }
leanc -O3 kl3.c -o laws.bin || exit 1
ulimit -s unlimited
(for d in 2 3 4 5; do timeout 50 ./laws.bin own $d; done) > own.log 2>&1 &
(timeout 30 ./laws.bin change 3; timeout 60 ./laws.bin change 4) > change.log 2>&1 &
(timeout 60 ./laws.bin uneven 4 3 101) > uneven9.log 2>&1 &
node angles.mjs > angles.log 2>&1 &
wait
cat own.log change.log uneven9.log
cut -c1-400 angles.log | head -12

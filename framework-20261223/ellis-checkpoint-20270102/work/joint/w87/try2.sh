#!/bin/bash
# the attack on the count of laws: plain, uneven places, changing strength, long waves. Side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c kl2.c laws2.lean < /dev/null > comp.log 2>&1 || { head -40 comp.log; exit 1; }
leanc -O3 kl2.c -o laws.bin || exit 1
ulimit -s unlimited
(for d in 2 3 4 5; do timeout 40 ./laws.bin plain $d; done) > plain.log 2>&1 &
(for d in 2 3 4 5; do timeout 60 ./laws.bin wave $d; done) > wave.log 2>&1 &
(timeout 30 ./laws.bin uneven 3 3 1; timeout 30 ./laws.bin uneven 3 3 101; timeout 30 ./laws.bin uneven 4 3 1; timeout 30 ./laws.bin uneven 4 3 2; timeout 30 ./laws.bin uneven 4 4 3) > uneven.log 2>&1 &
(timeout 30 ./laws.bin change 3; timeout 60 ./laws.bin change 4) > change.log 2>&1 &
wait
cat plain.log wave.log uneven.log change.log

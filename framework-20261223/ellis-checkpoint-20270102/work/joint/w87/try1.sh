#!/bin/bash
# which laws can a net have? Two to five directions, side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c kl.c laws.lean < /dev/null 2>&1 | grep -A7 error | head -50
leanc -O3 kl.c -o laws.bin || exit 1
ulimit -s unlimited
for d in 2 3 4 5; do (time timeout 75 ./laws.bin $d) > l$d.log 2>&1 & done
wait
cat l2.log l3.log l4.log l5.log | grep -v "^user\|^sys\|^$" | cut -c1-900

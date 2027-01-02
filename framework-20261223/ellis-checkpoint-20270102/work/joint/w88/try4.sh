#!/bin/bash
# the growing register: proofs and a count
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Carried.lean < /dev/null; echo "exit $?") > Carried.log 2>&1) &
timeout 50 node full.mjs > full.log 2>&1 &
wait
cut -c1-700 Carried.log | head -70
cat full.log

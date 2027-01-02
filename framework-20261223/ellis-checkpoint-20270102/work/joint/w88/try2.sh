#!/bin/bash
# the exact beat on the net, and the proofs. Side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
if ! grep -q "const exact" beat.mjs; then perl -0pi fix1.pl beat.mjs || exit 1; fi
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Time.lean < /dev/null; echo "exit $?") > Time.log 2>&1) &
timeout 80 node beat.mjs exact > exact.log 2>&1 &
timeout 80 node beat.mjs kinds > beatk.log 2>&1 &
timeout 80 node beat.mjs speed > beats.log 2>&1 &
wait
cut -c1-500 Time.log | head -80
cat exact.log beatk.log beats.log

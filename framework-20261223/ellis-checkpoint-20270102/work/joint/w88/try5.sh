#!/bin/bash
# readers as shares: proofs and a count, side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Shares.lean < /dev/null; echo "exit $?") > Shares.log 2>&1) &
timeout 60 node shares.mjs > shares.log 2>&1 &
wait
cut -c1-900 Shares.log | head -90
cat shares.log

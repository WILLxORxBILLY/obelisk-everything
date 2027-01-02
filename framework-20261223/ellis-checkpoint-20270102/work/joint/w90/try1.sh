#!/bin/bash
# run 90: proofs, the count of all small nets, and a few branches; side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w90" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Start.lean < /dev/null; echo "exit $?") > Start.log 2>&1) &
timeout 90 node kinds.mjs > kinds.log 2>&1 &
(for o in 0 100; do timeout 50 node mix.mjs 4 $o 12; done) > mixa.log 2>&1 &
(for o in 1000 10; do timeout 50 node mix.mjs 4 $o 12; done) > mixb.log 2>&1 &
wait
cut -c1-700 Start.log | head -70
cat kinds.log mixa.log mixb.log

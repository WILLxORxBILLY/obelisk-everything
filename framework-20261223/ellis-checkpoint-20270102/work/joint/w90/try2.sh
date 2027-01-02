#!/bin/bash
# the two repaired parts, and a few branches in three and five directions
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w90" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
grep -q "y & A\[0\]" kinds.mjs || perl -0pi fix1.pl kinds.mjs || exit 1
grep -q "sum_ite_mem" Start.lean || perl -0pi fix1.pl Start.lean || exit 1
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Start.lean < /dev/null; echo "exit $?") > Start.log 2>&1) &
timeout 90 node kinds.mjs > kinds.log 2>&1 &
(for o in 0 1000; do timeout 50 node mix.mjs 3 $o 10; done; timeout 50 node mix.mjs 5 0 10) > mixc.log 2>&1 &
(for o in 1000 100; do timeout 50 node mix.mjs 5 $o 10; done) > mixd.log 2>&1 &
wait
cut -c1-700 Start.log | head -50
cat kinds.log mixc.log mixd.log

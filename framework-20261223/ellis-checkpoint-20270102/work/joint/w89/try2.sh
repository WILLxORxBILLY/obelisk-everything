#!/bin/bash
# the other start, larger pasts; the proofs beside it
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w89" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
grep -q "linear in the size\|keep it with chance 1/m" meet.mjs || perl -0pi fix1.pl meet.mjs || exit 1
run() { timeout 70 node meet.mjs "$1" "$2" "$3" > "m_$1_$2.log" 2>&1; }
(run sets 2 10; run sets 3 10) &
(run sets 4 12) &
(run sets 5 10; run sets 6 10) &
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 90 lean Four.lean < /dev/null; echo "exit $?") > Four.log 2>&1) &
wait
cut -c1-700 Four.log | head -70
cat m_sets_*.log | cut -c1-400

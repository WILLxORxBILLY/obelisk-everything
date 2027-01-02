#!/bin/bash
# exact factoring of the law, and why news never grows in the core. Side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
if ! grep -q "detq" beat.mjs; then perl -0pi fix2.pl beat.mjs || exit 1; fi
awk 'function put(f,  l){while((getline l<f)>0)print l} /^end Time/{put("one.txt"); put("core.txt")} {print} /^#print axioms Time.mirror/{print "#print axioms Time.one_metric"; print "#print axioms Time.acts_never_grow"}' Time0.lean > Time.lean
(LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
 (timeout 100 lean Time.lean < /dev/null; echo "exit $?") > Time.log 2>&1) &
timeout 60 node beat.mjs exact > exact.log 2>&1 &
wait
cut -c1-600 Time.log | head -60
cat exact.log

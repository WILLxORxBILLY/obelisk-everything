#!/bin/bash
# the proofs of run 91
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w91" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 110 lean First.lean < /dev/null; echo "exit $?") > First.log 2>&1
cut -c1-900 First.log | head -90

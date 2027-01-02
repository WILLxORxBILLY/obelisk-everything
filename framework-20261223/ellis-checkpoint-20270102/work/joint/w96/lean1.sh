#!/bin/bash
# the proofs of run 96
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w96" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 110 lean OneI.lean < /dev/null; echo "exit $?") > OneI.log 2>&1
cut -c1-900 OneI.log | head -90

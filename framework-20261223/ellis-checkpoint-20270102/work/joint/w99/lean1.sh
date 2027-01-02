#!/bin/bash
# the proofs of run 99
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w99" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 80 lean Shared.lean < /dev/null; echo "exit $?") > Shared.log 2>&1
cut -c1-900 Shared.log | head -90

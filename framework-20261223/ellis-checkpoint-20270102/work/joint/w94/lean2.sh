#!/bin/bash
# the proofs of run 94
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w94" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 110 lean Write.lean < /dev/null; echo "exit $?") > Write.log 2>&1
cut -c1-900 Write.log | head -90

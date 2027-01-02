#!/bin/bash
# the proof file of run 87 with the last theorem
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w87" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 100 lean Forced.lean < /dev/null; echo "exit $?") > Forced.log 2>&1
cut -c1-500 Forced.log | head -50

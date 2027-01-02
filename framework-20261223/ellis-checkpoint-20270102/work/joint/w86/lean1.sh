#!/bin/bash
# compiles the proofs of run 86 against the files of runs 81 and 83
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w86" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
(timeout 90 lean Grain.lean < /dev/null; echo "exit $?") > Grain.log 2>&1
cut -c1-500 Grain.log | head -70

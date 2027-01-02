#!/bin/bash
# the proof file of run 85 with the addition on "far"
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
awk -v f=far.txt -f put2.awk ../place/Place.lean > Place2.lean
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"; export LEAN_PATH
(timeout 90 lean Place2.lean < /dev/null; echo "exit $?") > Place2.log 2>&1
cut -c1-500 Place2.log | head -60

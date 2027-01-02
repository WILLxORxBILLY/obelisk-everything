#!/bin/bash
# the proof file of run 88 with the theorem on one metric
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
if ! [ -f Time0.lean ]; then cp Time.lean Time0.lean; fi
awk -v f=one.txt '/^end Time/{while((getline l<f)>0)print l} {print} /^#print axioms Time.mirror/{print "#print axioms Time.one_metric"}' Time0.lean > Time.lean
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g")"; export LEAN_PATH
(timeout 100 lean Time.lean < /dev/null; echo "exit $?") > Time.log 2>&1
cut -c1-500 Time.log | head -50

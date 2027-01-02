#!/bin/bash
S=/tmp/claude-0/s/105217169109/scratchpad; M=/home/user/leanprover-community/mathlib4
P=$M/.lake/build/lib/lean; for d in $M/.lake/packages/*/; do P=$P:$d.lake/build/lib/lean; done
export LEAN_PATH=$P:$S/gp; cd $S/gp; timeout ${T:-110} $S/lean/lean-4.36.0-linux/bin/lean -o $1.olean $1.lean 2>&1 | cut -c1-900 | head -${N:-90}; echo "$1 exit ${PIPESTATUS[0]}"

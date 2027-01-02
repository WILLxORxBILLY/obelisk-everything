#!/bin/bash
# check.sh FILE [LINES]: compile one file of the work folder against Mathlib and the earlier files
H="$(cd "$(dirname "$0")" && pwd)"; export PATH=$H/lean-4.15.0-linux/bin:$PATH
P=$H/mathlib4/.lake/build/lib; for q in $H/mathlib4/.lake/packages/*/; do P=$P:${q}.lake/build/lib; done
cd $H/work && LEAN_PATH=$P:$H/work timeout 110 lean -R . -o $1.olean $1.lean 2>&1 | head -${2:-60}

#!/bin/bash
# Makes Signal.lean: bash build.sh <Growth.lean> <part2.lean> > Signal.lean
echo 'import Mathlib'
echo '/-! # Does a signal that crosses the net arrive stretched? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.'
echo 'The first part is copied from `Growth.lean`. -/'
sed -n '4,$p' "$1" | sed 's/^namespace Growth/namespace Signal/; /^\/-- \*\*1\. Not nearer,\*\*/,$d'
cat "$2"
for t in never_stretched never_overtakes arrival_law bunched ticks_not_stretched doubling_clock; do echo "#print axioms Signal.$t"; done

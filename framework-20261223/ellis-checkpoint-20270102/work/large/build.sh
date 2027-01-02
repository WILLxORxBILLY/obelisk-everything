#!/bin/bash
# Makes Large.lean: bash build.sh <Growth.lean> <part2.lean> > Large.lean
echo 'import Mathlib'
echo '/-! # Closed or endless? What a reader can know of the start in the large. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.'
echo 'The first part is copied from `Growth.lean`. -/'
sed -n '4,$p' "$1" | sed 's/^namespace Growth/namespace Large/; /^\/-- two start items that are two or more steps apart/,$d'
cat "$2"
for t in same_within_reach same_comparisons endless_is_never_seen closed_shows reads_growth; do echo "#print axioms Large.$t"; done

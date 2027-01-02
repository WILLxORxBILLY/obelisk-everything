#!/bin/bash
# Makes Clock.lean: bash build.sh <Growth.lean> <part2.lean> > Clock.lean
echo 'import Mathlib'
echo '/-! # Which count is time? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.'
echo 'The first lines are copied from `Growth.lean`. -/'
sed -n '4,$p' "$1" | sed 's/^namespace Growth/namespace Clock/; /^\/-- a row, as in/,$d'
cat "$2"
for t in time_is_a_count line_depth longest_is_depth twins ticks to_and_fro record_holds no_such_clock not_stretched only_if_slow; do echo "#print axioms Clock.$t"; done

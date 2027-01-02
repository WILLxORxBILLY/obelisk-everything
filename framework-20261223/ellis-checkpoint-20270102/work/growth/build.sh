#!/bin/bash
# Makes Growth.lean: bash build.sh <Ruler.lean> <Scale.lean> <part3.lean> > Growth.lean
echo 'import Mathlib'
echo '/-! # Can any start make space grow for a ruler? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.'
echo 'The first part is copied from `Ruler.lean`, and the second from `Scale.lean` (run 17). What is new begins at 1 of the third part. -/'
sed -n '4,$p' "$1" | sed 's/^namespace Ruler/namespace Growth/; /^\/-- \*\*2\. A kept ruler/,$d'
grep '^def From' "$2"; grep '^theorem bit' "$2"
sed -n '/^theorem link /,/^\/-- a way of k links/p' "$2" | sed '$d'
cat "$3"

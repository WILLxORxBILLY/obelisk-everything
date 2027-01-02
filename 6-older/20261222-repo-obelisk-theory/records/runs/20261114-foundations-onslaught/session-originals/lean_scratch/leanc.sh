#!/bin/sh
# Read-only compile of a scratch Lean file against the repository's prebuilt Mathlib and Obelisk
# libraries. Usage:  sh /tmp/obelisk-foundations-onslaught-20261114/lean_scratch/leanc.sh File.lean
# It runs plain `lean` (never `lake`), so it writes nothing into the repository.
L=/Users/will/Developer/obelisk/theory/proofs/lean
LP="$L/.lake/build/lib/lean"
for d in "$L"/.lake/packages/*/.lake/build/lib/lean; do LP="$LP:$d"; done
LEAN_PATH="$LP" exec "$HOME/.elan/bin/lean" +leanprover/lean4:v4.34.0 "$@"

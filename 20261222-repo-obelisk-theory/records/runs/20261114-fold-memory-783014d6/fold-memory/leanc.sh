#!/bin/sh
# Read-only compile of one scratch Lean file against the main checkout's prebuilt Mathlib.
# Plain `lean`, never `lake`: nothing is written into any checkout. Usage: sh leanc.sh File.lean
L=/Users/will/Developer/obelisk/theory/proofs/lean
LP=""
for d in "$L"/.lake/packages/*/.lake/build/lib/lean; do LP="$LP:$d"; done
export LEAN_PATH="${LP#:}"
cd "$(dirname "$0")" || exit 2
"$HOME/.elan/bin/lean" "+$(cat "$L/lean-toolchain")" "$1"
echo "exit $?"

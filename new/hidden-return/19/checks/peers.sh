#!/bin/sh
set -eu
export LEAN_PATH="$1/lean19"
mkdir -p "$LEAN_PATH"
for m in Turns Charts Words Boundary Conserved
do
    lean -j1 -o "$LEAN_PATH/$m.olean" "source/$m.lean"
done

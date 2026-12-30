#!/bin/sh
set -eu
root=${1:?path to a matching built Mathlib checkout}
LEAN_PATH="$root/.lake/build/lib/lean"
for f in "$root"/.lake/packages/*/.lake/build/lib/lean; do LEAN_PATH="$LEAN_PATH:$f"; done
export LEAN_PATH
lean --version
lean -j1 Transport.lean

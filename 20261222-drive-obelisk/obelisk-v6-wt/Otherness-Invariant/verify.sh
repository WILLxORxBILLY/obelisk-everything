#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${V6:-$HOME/Developer/obelisk-v6}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$PWD/.lake/build/lib/lean"
for d in .lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$PWD/$d"; done
lean --version
lean -DwarningAsError=true -j1 --root="$here" -o "$tmp/Invariant.olean" "$here/Invariant.lean"
{ echo 'import Invariant'; awk '/^theorem /{ print "#print axioms Otherness.Invariant."$2 }' "$here/Invariant.lean"; } >"$tmp/Audit.lean"
lean -DwarningAsError=true "$tmp/Audit.lean" | tee "$tmp/audit"
if grep -q 'sorryAx' "$tmp/audit"; then exit 1; fi
lean -DwarningAsError=true --run "$here/../Otherness-Foundations-2148/ReplayRepairs.lean" Invariant

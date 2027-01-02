#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/Obelisk"
export LEAN_PATH="$tmp"
lean -j1 -DwarningAsError=true --root=native -o "$tmp/Obelisk/Recovery.olean" native/Obelisk/Recovery.lean
echo 'import Obelisk.Recovery
#print axioms Obelisk.recovery_iff_constant_on_fibres' >"$tmp/Check.lean"
lean -j1 -DwarningAsError=true "$tmp/Check.lean"
lean -j1 -DwarningAsError=true --run ReplayRepairs.lean Obelisk.Recovery

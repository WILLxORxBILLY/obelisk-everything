#!/bin/sh
set -eu
export LEAN_PATH="$1/lean"
lean -j1 -DwarningAsError=true proof/Merge.lean >proof/Merge.log
test "$(grep -c 'depends on axioms' proof/Merge.log)" = 5
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/Merge.*; then exit 1; fi
echo 'Merge 5 checked'

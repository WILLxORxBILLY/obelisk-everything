#!/bin/sh
set -eu
export LEAN_PATH="$1/lean"
lean --root=../06/proof -o "$1/lean/Flow.olean" -DwarningAsError=true ../06/proof/Flow.lean >"$1/Flow.log"
cmp "$1/Flow.log" ../06/proof/Flow.log
for m in Drain Simulation Frequency Order; do
  lean --root=proof -o "$1/lean/$m.olean" -DwarningAsError=true proof/$m.lean >proof/$m.log
  echo "$m $(grep -c axioms proof/$m.log) Lean checks"
done
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' proof/*; then exit 1; fi

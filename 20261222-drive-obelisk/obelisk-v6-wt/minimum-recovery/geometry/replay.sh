#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$here/../../../obelisk-v6}"
git rev-parse HEAD
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for source in ../../forcing/{ChargeRefinements,Cohen,Lift,Quantum,RecoveryForcing,Context,Minimal} \
  ../otherness/{Pooled,Calibrated} ../from-otherness/{Born,Balance} ../tie/Tie ../entropy/Entropy \
  ../reverse/{Inverse,Rigidity,Algebra,Gravity} ../../gravity-record-pulse/PulseEntropy \
  ../focusing/{Focus,Readout,Pauli} Incidence Clocks Reversal Order; do
  dir=$(cd "$here/$(dirname "$source")" && pwd)
  name=$(basename "$source")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 "$here/verify.py"
echo 'Replay complete'

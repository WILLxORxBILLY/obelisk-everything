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
  ../../one-law/Other ../../otherness/{Otherness,Rules} ../from-otherness/Cycles ../entropy/Count ../otherness/{Pooled,Calibrated} ../from-otherness/{Born,Balance} ../tie/Tie ../entropy/Entropy \
  ../reverse/{Inverse,Rigidity,Flow,Fold,Superposition,Algebra,Gravity} ../../gravity-record-pulse/PulseEntropy \
  ../focusing/{Focus,Readout,Pauli,Seven} ../geometry/{Incidence,Clocks,Reversal,Order} LostSign Rate Vacuum Detector Covariant; do
  dir=$(cd "$here/$(dirname "$source")" && pwd)
  name=$(basename "$source")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 "$here/../geometry/verify.py"
python3 "$here/controls.py"
python3 "$here/tidal.py"
echo 'Replay complete'

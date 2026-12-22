#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
here=$PWD
repo="$here/../../obelisk-v6"
build=${AUDIT_BUILD:-$(mktemp -d)}
echo "$build" > "$here/code/build-location"
export LEAN_PATH="$build:$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
run_group(){
    local src=$1
    shift
    for name in "$@"; do
        echo "Checking $name"
        lean -j2 -DwarningAsError=true --root="$src" -o "$build/$name.olean" "$src/$name.lean" | tee "$build/$name.log"
        if grep -q 'sorryAx' "$build/$name.log"; then exit 1; fi
    done
}
lean --version
git -C "$repo" rev-parse HEAD
(cd ../disagreement-bridge && shasum -a 256 -c SHA256SUMS >/dev/null)
(cd ../obelisk-native && shasum -a 256 -c SHA256SUMS >/dev/null)
for n in Pairs Endpoint Overlap; do cmp ../disagreement-bridge/input/$n.lean ../obelisk-native/$n.lean; done
for n in Pooled Calibrated; do cmp ../disagreement-bridge/input/$n.lean ../minimum-recovery/otherness/$n.lean; done
for n in ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal; do cmp ../disagreement-bridge/input/$n.lean ../forcing/$n.lean; done
echo 'All archived source hashes and shared copies match.'
run_group "$here/../disagreement-bridge/input" ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal Pooled Calibrated Pairs Endpoint Overlap
run_group "$here/../disagreement-bridge" Height Relative Linked Mix Sharp Bound Device Tail
run_group "$here/../obelisk-native" FormOverlap Inevitable OneSite TwoSides
run_group "$here/../obelisk-native/triality" Triality
run_group "$here/../obelisk-native" Phase Join
echo 'Rebuilt all 27 modules.'

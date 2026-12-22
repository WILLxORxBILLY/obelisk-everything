#!/bin/bash
# Usage: OBELISK_REPO=/path/to/built/obelisk-v6 bash verify.sh
set -euo pipefail
cd "$(dirname "$0")"
base="$PWD"
repo="${OBELISK_REPO:-$base/../../obelisk-v6}"
tmp=$(mktemp -d "${TMPDIR:-/tmp}/linked-replay.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
export LEAN_PATH="$tmp:$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
lean --version
git -C "$repo" rev-parse HEAD
run_group(){
    local src=$1
    shift
    for name in "$@"; do
        echo "Checking $name"
        lean -j2 -DwarningAsError=true --root="$src" -o "$tmp/$name.olean" "$src/$name.lean" | tee "$tmp/$name.log"
        if grep -q 'sorryAx' "$tmp/$name.log"; then exit 1; fi
    done
}
(cd input && shasum -a 256 -c SHA256SUMS)
run_group "$base/input" ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal Pooled Calibrated
run_group "$base/input" Pairs Endpoint Overlap
run_group "$base" Height Relative Linked Mix Sharp Bound Device Tail
python3 -B check.py
echo "All proof modules and exact controls passed."

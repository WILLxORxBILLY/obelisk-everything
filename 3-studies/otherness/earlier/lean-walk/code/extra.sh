#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
here=$PWD
repo="$here/../../obelisk-v6"
build=$(cat code/build-location)
export LEAN_PATH="$build:$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
run_group(){
    local src=$1; shift
    for name in "$@"; do
        echo "Checking $name"
        lean -j2 -DwarningAsError=true --root="$src" -o "$build/$name.olean" "$src/$name.lean" | tee "$build/$name.log"
        if grep -q 'sorryAx' "$build/$name.log"; then exit 1; fi
    done
}
run_group "$here/control" Fan Erasure Alignment Population Invariant TunedDevice Criterion
run_group "$here/../otherness" Otherness Rules Contrast Exchanges Forest Admissible Square Ten TenExamples Result Fibers
run_group "$here/../minimum-recovery/from-otherness" Cycles Born Balance
run_group "$here/../charge-recovery" Closure Transport Returns
run_group "$here/../forcing/named" Named
echo 'Additional modules passed.'

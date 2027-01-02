#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
v6="${V6:-$here/../../../obelisk-v6}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$v6"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean"
for directory in "$PWD"/.lake/packages/*/.lake/build/lib/lean; do
    export LEAN_PATH="$LEAN_PATH:$directory"
done
for path in ../../charge-separation/{BlockDeletion,Transvection,Motion,Cone} ../../Otherness-Propagation/{Branch,Memory,Confinement} Intrinsic; do
    directory=$(cd "$here/$(dirname "$path")" && pwd)
    name=$(basename "$path")
    echo "Checking $name"
    lean -j1 -DwarningAsError=true --root="$directory" -o "$work/$name.olean" "$directory/$name.lean" | tee "$work/$name.log"
    if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
echo "The intrinsic operation and its seven study dependencies passed."

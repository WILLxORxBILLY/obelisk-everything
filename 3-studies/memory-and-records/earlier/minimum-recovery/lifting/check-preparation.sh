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
for source in ../four-probes/Four Twist Realization Preparation; do
    directory=$(cd "$here/$(dirname "$source")" && pwd)
    name=$(basename "$source")
    echo "Checking $name"
    lean -j1 -DwarningAsError=true --root="$directory" -o "$work/$name.olean" "$directory/$name.lean" | tee "$work/$name.log"
    if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
echo "The preparation proofs and three study dependencies passed."

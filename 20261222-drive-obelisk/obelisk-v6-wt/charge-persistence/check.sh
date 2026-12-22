#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=${1:-"$here/../../obelisk-v6"}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$repo"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for name in BlockDeletion Transvection Motion Cone Action Flow Peak Limit Dichotomy FiniteLaw Joint; do
 lean -j2 -DwarningAsError=true --root="$here" -o "$work/$name.olean" "$here/$name.lean" | tee "$work/$name.log"
 if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
echo 'All eleven modules passed.'

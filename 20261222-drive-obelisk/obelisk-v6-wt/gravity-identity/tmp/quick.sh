#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo="$here/../../obelisk-v6"
work=$here/tmp; mkdir -p $work

cd "$repo"
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for name in "$@"; do
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$name.olean" "$here/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
echo "Both modules passed"

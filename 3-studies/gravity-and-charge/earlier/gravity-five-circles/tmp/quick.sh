#!/bin/bash
set -euo pipefail
here=$PWD
cd ../../obelisk-v6
export LEAN_PATH="$here/tmp:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for name in "$@"; do
lean -j2 -DwarningAsError=true --root="$here" -o "$here/tmp/$name.olean" "$here/$name.lean"
done

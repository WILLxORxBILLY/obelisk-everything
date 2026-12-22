#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work="$here/build"
mkdir -p "$work"
cd "$here/../../../obelisk-v6"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$here/../entropy/build:$here/../tie/build:$here/../from-otherness/build:$here/../otherness/build:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
if [[ $# -eq 0 ]]; then set -- Inverse Rigidity Flow Fold Superposition; fi
for file in "$@"; do
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$file.olean" "$here/$file.lean" | tee "$work/$file.log"
  if grep -q sorryAx "$work/$file.log"; then exit 1; fi
done

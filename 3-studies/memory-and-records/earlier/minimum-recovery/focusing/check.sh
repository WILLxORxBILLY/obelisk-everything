#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
base="$here/.."
work="$here/build"
mkdir -p "$work"
cd "$here/../../../obelisk-v6"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$base/reverse/build:$base/entropy/build:$base/tie/build:$base/from-otherness/build:$base/otherness/build:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
if [[ $# -eq 0 ]]; then set -- PulseEntropy Focus Readout Pauli Seven; fi
for file in "$@"; do
  dir="$here"
  if [[ "$file" == PulseEntropy ]]; then dir="$base/../gravity-record-pulse"; fi
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$file.olean" "$dir/$file.lean" | tee "$work/$file.log"
  if grep -q sorryAx "$work/$file.log"; then exit 1; fi
done

#!/usr/bin/env bash
# Run with the directory containing the 20 pinned .olean files as argument.
set -euo pipefail
cd "$(dirname "$0")"
D=$(realpath "$1")
test -f "$D/ForceDictionary.olean"
lean --version
batch() {
  local rev=$1 prefix=$2 file name dir
  dir=$(mktemp -d)
  shift 2
  for file in "$@"; do
    name=${file##*/}
    git show "$rev:$prefix/$file.lean" > "$dir/$name.lean"
    echo "$rev $prefix/$file.lean"
    (cd "$dir"
     sha256sum "$name.lean"
     if grep -nE '\b(sorry|admit|native_decide|axiom|run_cmd|unsafe)\b|#eval' "$name.lean"; then exit 1; fi
     echo "lean -j2 -DwarningAsError=true -o $name.olean $name.lean"
     LEAN_PATH="$dir:$D" lean -j2 -DwarningAsError=true -o "$name.olean" "$name.lean"
     echo 'exit 0')
  done
}
batch cd7695472c1cdf3142a91f997a83d689d71adf0e new/report-parity before/Orbit before/Envelope access/Symmetry access/Collision access/Local
batch cb8b6d65017a9449fc60f19ee7991a8a60997788 new/entropy-geometric-frontier-20261228/participation reach/Reach slot/Slot slot/Return
batch 657e33b39c1fef73a00545234bc43b86b1677805 new/open-exploration-20261228 origin/Frontier origin/Switch existence/First invariant/Price invariant/Path
batch a633699f71fa0ee615bd8b0d62ae6daad56552aa new/shared-boundary PortSource Interface

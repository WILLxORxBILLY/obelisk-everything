#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
base="${1:-$HOME/Developer/obelisk-v6}"
cd "$base"
echo "Obelisk v6 $(git rev-parse HEAD)"
lean --version
obj="$(mktemp -d)"
trap 'rm -rf "$obj"' EXIT
export LEAN_PATH="$obj:$PWD/.lake/build/lib/lean"
for lib in "$PWD"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib"; done
compile() {
    local root="$1" name="$2"
    echo "Checking $name"
    lean -j1 -DwarningAsError=true --root="$root" -o "$obj/$name.olean" "$root/$name.lean" | tee "$obj/$name.log"
    if grep -Eq 'sorryAx|admit' "$obj/$name.log"; then exit 1; fi
}
compile "$here/../../Obeliskal-Theory/checks/block" BlockDeletion
compile "$here/../../Otherness-Foundations-2036/input/Plane" Transvection
compile "$here/../execution" Device
compile "$here/../persistence" Four
compile "$here/../closure" WitnessData
compile "$here/../closure" Close
compile "$here/../access" Access
compile "$here" Valence
compile "$here/../../charge-persistence" Motion
compile "$here/../../charge-persistence" Cone
compile "$here" Sign
python3 -B "$here/test.py"

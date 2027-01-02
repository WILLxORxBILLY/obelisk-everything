#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work="$here/build"
mkdir -p "$work"
cd "$here/../../../obelisk-v6"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$here/../otherness/build:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
verify() {
 local dir=$1 name=$2
 echo "Checking $name"
 lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
 if grep -q sorryAx "$work/$name.log"; then exit 1; fi
}
if [[ "${1:-}" = base || $# -eq 0 ]]; then
 verify "$here/../../otherness" Otherness
 verify "$here/../../otherness" Rules
fi
if [[ "${1:-}" != base ]]; then
 for n in "${@:-}"; do if [[ -n "$n" ]]; then verify "$here" "$n"; fi; done
 if [[ $# -eq 0 ]]; then verify "$here" Cycles; verify "$here" Born; verify "$here" Balance; fi
fi

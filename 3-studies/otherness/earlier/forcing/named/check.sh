#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for module in Cohen Lift Quantum RecoveryForcing; do
  lean -j2 -DwarningAsError=true --root="$here/.." -o "$work/$module.olean" "$here/../$module.lean"
done
lean -j2 -DwarningAsError=true "$here/Named.lean"

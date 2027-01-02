#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for m in Carry Displacements Progression Generated Gap Prime Free One Derive Axiom Unbounded Models; do
  dir="$here"
  if [[ ! -e "$dir/$m.lean" ]]; then dir="$here/../universal"; fi
  printf '\nChecking %s\n' "$m"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$m.olean" "$dir/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nClean replay passed.\n'

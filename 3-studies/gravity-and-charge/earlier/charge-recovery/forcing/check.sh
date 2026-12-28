#!/bin/bash
# Run against a built Obelisk v6 checkout. The directory of artifacts remains untouched.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=${1:-"$HOME/Developer/obelisk-v6"}
cd "$repo"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for name in ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal; do
  printf '\nChecking %s\n' "$name"
  lean -j2 -DwarningAsError=true --root="$here" -o "$work/$name.olean" "$here/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
printf '\nAll seven modules passed.\n'


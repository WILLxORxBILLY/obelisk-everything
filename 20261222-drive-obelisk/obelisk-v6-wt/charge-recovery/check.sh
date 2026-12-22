#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=${1:-"$HOME/Developer/obelisk-v6"}
src=${2:-"$here/forcing"}
work="$here/tmp/cache"
mkdir -p "$work"
cd "$repo"
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for name in ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal Closure Transport Returns; do
  root="$src"
  case "$name" in Closure|Transport|Returns) root="$here";; esac
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$root" -o "$work/$name.olean" "$root/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
echo 'All ten modules passed.'

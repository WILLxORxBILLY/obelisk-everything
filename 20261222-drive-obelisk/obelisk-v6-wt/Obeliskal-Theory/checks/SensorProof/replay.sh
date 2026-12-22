#!/bin/bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
if [ $# = 0 ]; then set -- "$HOME/Developer/obelisk-v6"; fi
repo=$(cd "$1" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$repo"
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
echo "External v6 checkout at $(git rev-parse HEAD)"
lean --version
for mod in Turn Minimax Bearing Loss Angle; do
  echo "Compiling $mod.lean with -DwarningAsError=true -j2"
  lean --root="$src" -DwarningAsError=true -j2 -o "$work/$mod.olean" "$src/$mod.lean" | tee "$work/$mod.log"
  python3 "$src/audit.py" "$src/$mod.lean" "$work/$mod.log"
done
echo "PASS. All five files compiled. Axiom reports checked against the three permitted standard axioms."

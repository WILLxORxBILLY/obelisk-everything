#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
for f in Orientation.lean; do
  m=$(basename "$f" .lean)
  lean -j1 -DwarningAsError=true --root="$(dirname "$f")" -o "$work/$m.olean" "$f" | tee "$work/log"
  python3 ../SensorProof/audit.py "$f" "$work/log"
done
lean -j1 -DwarningAsError=true --run ../extended/ReplayRepairs.lean Orientation
echo PASS

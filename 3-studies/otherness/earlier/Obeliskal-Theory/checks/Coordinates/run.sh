#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"/..
repo="${V6:-$HOME/Developer/obelisk-v6}"
test "$(git -C "$repo" rev-parse HEAD)" = b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
for f in Loop/Phase.lean Loop/Rank.lean Loop/Carrier.lean Coordinates/Frames.lean; do
  m=$(basename "$f" .lean)
  lean -j1 -DwarningAsError=true --root="$(dirname "$f")" -o "$work/$m.olean" "$f" | tee "$work/log"
  python3 Loop/audit.py "$f" "$work/log"
done
lean -j1 -DwarningAsError=true --run extended/ReplayRepairs.lean Phase Rank Carrier Frames
echo PASS

#!/bin/bash
# Independent rebuild and kernel replay of the seventeen edition files.
set -euo pipefail
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
test "$(git -C "$repo" rev-parse HEAD)" = b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
lean --version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
for m in Terms Identity Origin Span Dual Split RepoBridge Cohen; do
  p=$(python3 -c 'import json,sys;print(next("input/"+k for k in json.load(open("plan.json")) if k.endswith("/"+sys.argv[1]+".lean")))' "$m")
  lean -j1 -DwarningAsError=true --root="$(dirname "$p")" -o "$work/$m.olean" "$p" >"$work/$m.log" || { cat "$work/$m.log"; exit 1; }
done
for m in Otherness FourthProbe Applications Trials Locked Capacity Joins BlockDeletion Carrier Link Profiles Probe Turn Minimax Bearing Loss Angle; do
  p=$(find fresh block SensorProof -name "$m.lean")
  echo "Compiling $p"
  lean -j1 -DwarningAsError=true --root="$(dirname "$p")" -o "$work/$m.olean" "$p" >"$work/$m.log" || { cat "$work/$m.log"; exit 1; }
done
recheck() {
  lean -j1 -DwarningAsError=true --run extended/ReplayRepairs.lean "$@"
}
recheck Otherness FourthProbe Applications Trials Locked Capacity Joins
recheck BlockDeletion Carrier Link Profiles Probe
recheck Turn Minimax Bearing Loss Angle
echo PASS

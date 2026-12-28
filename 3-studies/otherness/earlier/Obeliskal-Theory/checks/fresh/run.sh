#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
for mod in Terms Identity Origin Span Dual Split RepoBridge Cohen Otherness FourthProbe Applications Trials Locked Capacity Joins; do
  if [ -f "$PWD/$mod.lean" ]; then path=$PWD/$mod.lean; else path=$(python3 -c 'import json,sys; print(next("../input/"+p for p in json.load(open("../plan.json")) if p.endswith("/"+sys.argv[1]+".lean")))' "$mod"); fi
  echo "$path"
  lean --root="$(dirname "$path")" -DwarningAsError=true -j1 -o "$work/$mod.olean" "$path" | tee "$work/$mod.log"
  if grep -Eq "sorryAx|ofReduceBool|ofReduceNat" "$work/$mod.log"; then exit 1; fi
done
echo 'PASS'

#!/bin/bash
set -eu
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
mod=ObeliskV6.Bridges.GraphGauge
base=ObeliskV6/Bridges/GraphGauge
export LEAN_PATH="$work:$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
mkdir -p "$work/ObeliskV6/Bridges"
for root in ObeliskV6 ObeliskV6/Bridges; do
 for obj in "$repo/.lake/build/lib/lean/$root"/*; do
  tailpath="$root/$(basename "$obj")"
  if [[ "$tailpath" != ObeliskV6/Bridges && "$tailpath" != "$base".* ]]; then ln -s "$obj" "$work/$tailpath";fi
 done
done
lean -j1 -o "$work/$base.olean" "$base.lean"
lean -j1 --run ../ReplayRepairs.lean "$mod"

#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp ../../Protected.lean "$tmp"/
(cd "$tmp"; lean -j2 -DwarningAsError=true -o Protected.olean Protected.lean) | diff -u ../../logs/Protected.log -
LEAN_PATH="$tmp" lean -j2 -DwarningAsError=true Prune.lean | diff -u Prune.log -
export LEAN_PATH="$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean;do export LEAN_PATH="$LEAN_PATH:$lib";done
lean -j2 -DwarningAsError=true ../../Cube.lean | diff -u ../../logs/Cube.log -
echo 'PASS 6 new pruning reports and 13 reports from the earlier protected and word-cube reconstructions'

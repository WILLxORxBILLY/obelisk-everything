#!/usr/bin/env bash
set -euo pipefail
out=$(cd "$(dirname "$0")" && pwd)
cd "$out/../../../obelisk-v6"
export LEAN_PATH="$PWD/.lake/build/lib/lean"
for dir in "$PWD"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dir"; done
lean -j2 -DwarningAsError=true "$out/Selection.lean" | tee "$out/Selection.log"

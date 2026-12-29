#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pin=e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b
dir=$(mktemp -d)
git show "$pin:new/report-parity/before/Orbit.lean" > "$dir/Orbit.lean"
cp Kernel.lean "$dir/"
cd "$dir"
export LEAN_PATH="$dir"
lean --version
lean --version | grep -F 'version 4.36.0'
for f in Orbit Kernel; do
  echo "lean -j2 -DwarningAsError=true -o $f.olean $f.lean"
  lean -j2 -DwarningAsError=true -o "$f.olean" "$f.lean"
  echo "exit 0"
done
if grep -nE '\b(sorry|admit|axiom)\b' *.lean; then exit 1; fi

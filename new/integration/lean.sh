#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pin=e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b
dir=$(mktemp -d)
git show "$pin:new/report-parity/before/Orbit.lean" > "$dir/Orbit.lean"
git show fa8a0e812a235a7665398c7a91dc6e05a39f7af4:new/open-exploration-20261228/invariant/Half.lean > "$dir/Half.lean"
for file in before/Envelope access/Symmetry access/Collision access/Local access/Relations; do
  git show "29b914c0536fb7ddcfd6f7ec973427844ced8315:new/report-parity/$file.lean" > "$dir/${file##*/}.lean"
done
cp Kernel.lean Swap.lean Listening.lean Triangle.lean Four.lean Six.lean Interleave.lean Oriented.lean Star.lean Clock.lean Stages.lean SeedBank.lean Sign.lean Readout.lean NoActivation.lean Loops.lean "$dir/"
cd "$dir"
export LEAN_PATH="$dir"
lean --version
lean --version | grep -F 'version 4.36.0'
for f in Orbit Kernel Swap Listening Triangle Four Six Interleave Oriented Star Clock Stages SeedBank Sign Readout Half NoActivation Envelope Symmetry Collision Local Relations Loops; do
  echo "lean -j2 -DwarningAsError=true -o $f.olean $f.lean"
  lean -j2 -DwarningAsError=true -o "$f.olean" "$f.lean"
  echo "exit 0"
done
if grep -nE "^[[:space:]]*(private |protected )?axiom " *.lean; then exit 1; fi
if grep -nE '\b(sorry|admit|native_decide)\b' *.lean; then exit 1; fi

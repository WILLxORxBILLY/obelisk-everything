#!/usr/bin/env bash
# Replay the archived December 23 pickup using only Lean's Init.
set -euo pipefail
cd "$(dirname "$0")"
base=5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d
git_root=$(git rev-parse --show-toplevel)
lean --version
for name in QuarterTurn PairLaw; do
  path="beal-pickup-20261223/lean/$name.lean"
  printf '%s\n' "$base:$path"
  git -C "$git_root" show "$base:$path" | sha256sum
  git -C "$git_root" show "$base:$path" | lean --stdin
done
echo PASS

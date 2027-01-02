#!/usr/bin/env bash
# Build the atlas's Lean library as tracked (lake build), then compile each Gaussian file alone to capture its #print axioms lines.
set -u
source ../lean/env.sh
cd $X6/lean/proj || exit 1
echo "# $(date -u +%FT%TZ)  lean: $(lean --version)"
echo "# mathlib: $(git -C .lake/packages/mathlib rev-parse HEAD)"
echo '$ lake build Mathlib --no-build   # Mathlib must come from the cache, not be rebuilt'
lake build Mathlib --no-build 2>&1 | tail -2; echo "[exit ${PIPESTATUS[0]}]"
echo '$ lake build'
s=$(date +%s); lake build -v 2>&1 | grep -v '^trace:' | tail -200; ec=${PIPESTATUS[0]}; echo "[lake build exit $ec, $(( $(date +%s) - s )) s]"
for f in Gaussian GaussianLow GaussianSharp GaussianTop; do
  echo; echo "\$ lake env lean Obelisk/$f.lean"
  s=$(date +%s); lake env lean Obelisk/$f.lean 2>&1; echo "[exit $?, $(( $(date +%s) - s )) s]"
done

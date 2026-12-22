#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
OBJ="$(mktemp -d)"
trap 'rm -rf "$OBJ"' EXIT
source env.sh
test "$(git -C "$repo" rev-parse HEAD)" = b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
git -C "$repo" rev-parse HEAD
git -C "$repo/.lake/packages/mathlib" rev-parse HEAD
lean --version
shasum -a 256 "$repo/.lake/build/lib/lean/ObeliskV6/Bridges/ConstitutiveDistinctions.olean"
for f in AnonymousThird BlockDeletion Transvection Plane AnonymousPlane NativePlane SymmetryPeriod QuarterBound OrbitBound Spectrum CycleIndex Realizations OrbitTests OrbitCount Answer; do
  shasum -a 256 "$f.lean"
  check "$f"
done
echo "Strict replay passed."

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=1
export VECLIB_MAXIMUM_THREADS=1
for f in links field profile probe compression lattice from_readings invariant; do
  echo "Running $f.py"
  python3 -B -Werror "$f.py"
done
if [[ -n "${OBELISK_ROOT:-}" ]]; then
  d=$PWD
  for f in DualLift Exchange OtherCharge ProbeBound Shear; do
    (cd "$OBELISK_ROOT" && lake env lean "$d/$f.lean")
  done
fi

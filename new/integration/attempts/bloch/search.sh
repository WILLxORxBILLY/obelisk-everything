#!/usr/bin/env bash
# Exploratory floating-point search, not part of verification.
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
export PYTHONPATH="$src/../../capacity"
work=$(mktemp -d)
echo "$work"
cd "$work"
for name in optflag flagd extra full small2 iterate export hessian_bound; do
  python3 -B "$src/$name.py" >"$name.log"
done

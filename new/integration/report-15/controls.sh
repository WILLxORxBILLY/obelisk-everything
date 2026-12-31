#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export OPENBLAS_NUM_THREADS=1
for src in panel audit game; do python3 -B "$src.py"; done
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '20 supporting Lean statements, 26 native single reversals and 248 additional input programs verified'

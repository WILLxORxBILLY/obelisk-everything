#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export OPENBLAS_NUM_THREADS=1
for src in clock fold game adversary service transport; do python3 -B "$src.py"; done
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '14 supporting Lean statements, upstream fold and 14 native individual reversal checks verified'

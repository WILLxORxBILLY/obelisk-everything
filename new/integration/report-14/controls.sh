#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
for src in streams calibration audit clock; do python3 -B "$src.py"; done
for kind in fourteen sixteen; do
  OB_PATH=$kind python3 -B defect.py
  OB_PATH=$kind python3 -B loader.py
done
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '21 supporting Lean lemmas and 142 native judgments with individual reversal controls verified'

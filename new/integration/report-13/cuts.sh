#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE OB_PATH
python3 -B loss.py
python3 -B fans.py
for d in fourteen sixteen; do OB_PATH=$d python3 -B contact13.py; done

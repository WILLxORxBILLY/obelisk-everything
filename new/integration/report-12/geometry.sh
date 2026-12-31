#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
python3 -B wave.py
python3 -B three.py
python3 -B short.py
python3 -B fork.py

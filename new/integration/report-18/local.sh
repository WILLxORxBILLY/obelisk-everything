#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
bash controls.sh
python3 -B build.py
if [[ "${1:-}" == --render ]]; then
  python3 -B render.py | diff -u certificates/render.log -
  cat certificates/render.log
fi

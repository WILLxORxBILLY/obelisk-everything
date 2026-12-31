#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
bash five.sh | diff -u certificates/five.log -
cat certificates/five.log
bash geometry.sh | diff -u certificates/geometry.log -
cat certificates/geometry.log
for diagram in eleven twelve; do OB_PATH=$diagram python3 -B device.py; done
python3 -B audit.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '15 supporting Lean lemmas and 100 native judgments with individual reversals checked'
python3 -B build.py
if [[ "$#" != 0 && "$1" == --render ]]; then
  python3 -B render.py | diff -u certificates/render.log -
  cat certificates/render.log
fi

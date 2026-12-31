#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
bash cuts.sh | diff -u certificates/cuts.log -
cat certificates/cuts.log
(python3 -B limit.py; python3 -B cycle.py) | diff -u certificates/limit.log -
cat certificates/limit.log
for kind in fourteen sixteen; do OB_PATH=$kind python3 -B device.py; done
python3 -B audit.py
python3 -B enumerate13.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '14 supporting Lean lemmas and 128 native judgments with individual reversals checked'
python3 -B build.py
if [[ "$#" != 0 && "$1" == --render ]]; then
  python3 -B render.py | diff -u certificates/render.log -
  cat certificates/render.log
fi

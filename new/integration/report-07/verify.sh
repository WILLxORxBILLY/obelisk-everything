#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
: "${B:?Set B to the pinned obelisk-lang executable}"
bash ../report-06/verify.sh
python3 -B controls.py
python3 -B jordan.py
python3 -B precision.py
python3 -B intervals.py
python3 -B rate.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
python3 -B build.py
echo 'Reports 01 to 07 verified including 14 new Lean lemmas and 12 native reversals'
if [[ "${1:-}" == --render ]]; then
    python3 -B render.py | diff -u certificates/render.log -
    echo 'Browser interaction and layout tests passed'
fi

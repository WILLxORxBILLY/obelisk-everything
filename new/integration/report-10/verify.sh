#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
: "${B:?Set B to the pinned obelisk-lang executable}"
bash ../report-09/verify.sh
python3 -B checks.py | diff -u certificates/exact.log -
cat certificates/exact.log
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
python3 -B build.py
echo 'Reports 01 to 10 verified including 16 new Lean lemmas and 33 native reversals'
if [[ "$#" != 0 && "$1" == --render ]]; then
    python3 -B render.py | diff -u certificates/render.log -
    echo 'Browser interaction and layout tests passed'
fi

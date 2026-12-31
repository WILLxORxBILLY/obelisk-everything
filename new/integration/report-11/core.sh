#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
: "${B:?Set B to the pinned obelisk-lang executable}"
bash ../report-10/verify.sh
python3 -B discover.py
(python3 -B path.py && python3 -B witness.py) | diff -u certificates/path.log -
cat certificates/path.log
python3 -B signs.py
python3 -B audit.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo 'Reports 01 to 11 verified including 18 new Lean lemmas and 41 native reversals'

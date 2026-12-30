#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
: "${B:?Set B to the pinned obelisk-lang executable}"
bash ../report-08/verify.sh
python3 -B fibres.py
python3 -B independent.py
python3 -B game.py
python3 -B dual.py
python3 -B bridges.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
python3 -B build.py
echo 'Reports 01 to 09 verified including 21 new Lean lemmas and 27 native reversals'
if [[ "$#" != 0 && "$1" == --render ]]; then
    python3 -B render.py | diff -u certificates/render.log -
    echo 'Browser interaction and layout tests passed'
fi

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
: "${B:?Set B to the pinned obelisk-lang executable}"
bash ../report-02/verify.sh
python3 -B profiles.py
python3 -B controls.py
python3 -B frontier.py
python3 -B rows.py
python3 -B growth.py
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
python3 -B build.py
echo 'Report 03 and both prior reports verified, including Lean and all 22 new native reversals'
if [[ "${1:-}" == --render ]]; then
    python3 -B render.py | diff -u certificates/render.log -
    echo 'Browser interaction and layout tests passed'
fi

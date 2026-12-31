#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export PYTHONPATH="../report-16:..:../capacity:${PYTHONPATH:-}" OPENBLAS_NUM_THREADS=1
for src in moments projective finite exclude construct interfaces program joint; do
    python3 -B "$src.py"
done
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
echo '16 Lean statements and 33 individually reversed native judgments verified'
python3 -B build.py
if [[ "${1:-}" == --render ]]; then
  python3 -B render.py | diff -u certificates/render.log -
  cat certificates/render.log
fi

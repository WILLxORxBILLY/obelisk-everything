#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH
bash checks.sh
python3 -B build.py
if [[ "${1:-}" == --render ]]; then
    python3 -B render.py | diff -u data/render.log -
    cat data/render.log
fi

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
python3 -B bandcheck.py
python3 -B build.py
if [[ "$#" != 0 && "$1" == --render ]]; then
  python3 -B render.py | diff -u certificates/render.log -
  cat certificates/render.log
fi

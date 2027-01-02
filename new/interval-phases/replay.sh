#!/usr/bin/env bash
set -euo pipefail
: "${B:?absolute interpreter path}"
export PYTHONDONTWRITEBYTECODE=1
python interval.py | tee interval.txt
lean --trust=0 -DwarningAsError=true Interval.lean

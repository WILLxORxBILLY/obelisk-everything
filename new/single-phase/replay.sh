#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?absolute interpreter path}"
lean --trust=0 -DwarningAsError=true Check.lean
python tests.py

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
lean -j2 -DwarningAsError=true Recipient.lean
python3 -B audit.py
python3 -B native.py
python3 -B anchor.py

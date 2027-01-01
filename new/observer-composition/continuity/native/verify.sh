#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
test -x "$B"
python3 -B run.py
python3 -B receipt.py

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
test -x "$B"
test "$B" != "-"
python3 -B stock.py | cmp - data.json
python3 -B native.py

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "${B:?Supply an absolute path to obelisk-lang}"
unset PYTHONOPTIMIZE
python3 -B search.py
python3 -B generate.py

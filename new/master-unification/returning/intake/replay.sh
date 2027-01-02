#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py | diff check.log -
if (( $# )); then
    python3 -B residual.py "$1" | diff residual.log -
fi

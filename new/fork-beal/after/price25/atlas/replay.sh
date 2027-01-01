#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
echo "PASS atlas source, receipts, 136 intervals, six viewport widths and three static plates"

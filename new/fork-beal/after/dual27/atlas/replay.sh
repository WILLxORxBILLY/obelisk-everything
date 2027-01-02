#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB build.py |diff -u build.log -
python3 -IB render.py |diff -u render.log -
tail -1 render.log

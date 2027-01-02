#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB build.py |diff -u build.log -
python3 -IB render.py |diff -u render.log -
echo 'PASS atlas source tables, 4 plates, 6 viewports, all wire roles, 257 inputs, 256 masks and omission controls'

python3 -IB shift.py |diff -u shift.log -
echo "PASS shift plate and linked pairs"

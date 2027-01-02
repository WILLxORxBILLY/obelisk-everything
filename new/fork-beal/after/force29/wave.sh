#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
lean -DwarningAsError=true Energy.lean |diff -u energy.log -
python3 -IB spectral.py |diff -u spectral.log -
python3 -IB refine.py |diff -u refine.log -
python3 -IB wave.py "$BIN" |diff -u wave.log -
echo 'PASS spectral paths, terminal tests, affine supports, 97155 kernels, 255 failed enlargements, native six-product witness'

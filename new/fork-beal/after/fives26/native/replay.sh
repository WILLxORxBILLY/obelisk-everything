#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${BIN:?absolute path to the native obelisk-lang executable}"
python3 -IB five.py "$BIN" |diff -u native.log -
echo 'PASS 4,454 products, 256 native inputs, 4,488 outputs, six verdict pairs and eight deletions'
python3 -IB symbolic.py |diff -u symbolic.log -
echo 'PASS all 2^40 inputs by symbolic ANF and actual wire rank, six excess directions'
python3 -IB alias.py "$BIN" |diff -u alias.log -
echo 'PASS 4,453-product alias on calibration and its single legal reversal, three verdict pairs'

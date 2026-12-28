#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B domains/blocks.py "${V6:-$HOME/Developer/obelisk-v6}" | diff - domains/blocks.log
python3 -B domains/calibration.py | diff - domains/calibration.log
(
cd spread
python3 -B check.py
python3 -B petersen.py
python3 -B weighted.py
)
python3 -B uniform.py | diff - records/uniform.log
python3 -B generate.py
echo 'PASS all witness computations'

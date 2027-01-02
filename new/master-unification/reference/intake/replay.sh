#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py | diff check.log -
python3 -B cost.py | diff cost.log -
lean -DwarningAsError=true Witness.lean | diff lean.log -
echo 'PASS Master VI intake, historical hashes, two parity prices, rational inequalities'

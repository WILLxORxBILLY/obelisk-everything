#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
(
 cd tower
 python3 -B tower.py ../spread
 python3 -B packings.py
 python3 -B count_tower.py packings.json
 python3 -B identify.py
 python3 -B recovery.py
)
python3 -B compile_tower.py
python3 -B domains/bridge_check.py |diff - domains/bridge_check.log
echo "PASS independent Pauli tests"

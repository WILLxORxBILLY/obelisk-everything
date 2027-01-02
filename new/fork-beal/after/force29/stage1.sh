#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB core.py "$REPO" "$SWIFTC"|diff -u core.log -
python3 -IB saturation.py|diff -u saturation.json -
lean -DwarningAsError=true Saturation.lean|diff -u saturation.log -
python3 -IB program.py "$BIN"|diff -u program.log -
echo 'PASS 14 Core graphs, 6 fresh-decoder programs and 484 .obl verdict pairs'

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -IB check.py "$REPO" "$SWIFTC"|diff -u core.log -
python3 -IB keys.py "$BIN"|diff -u keys.log -
echo 'PASS 231-key active Core repair, command closure, Keys.obl 512 columns and 10 verdict pairs'

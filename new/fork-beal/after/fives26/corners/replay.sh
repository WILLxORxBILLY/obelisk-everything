#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version | grep -q 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9
lean -j2 -DwarningAsError=true Corner.lean |diff -u Corner.log -
python3 -IB check.py |diff -u check.log -
echo "PASS corner consistency, Python and two Lean kernel declarations"

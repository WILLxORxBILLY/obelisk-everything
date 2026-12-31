#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
python3 -B rank.py
saved=$(mktemp)
cp ledger.json "$saved"
python3 -B capture.py
cmp "$saved" ledger.json
python3 -B independent.py

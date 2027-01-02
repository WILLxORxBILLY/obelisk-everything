#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8 PYTHONDONTWRITEBYTECODE=1
test -x "$OBELISK"
python3 -c 'import sys,numpy;print(sys.version,numpy.__version__)'
lean --version
node --version
sha256sum -c --quiet inputs/sha256
bash formal.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B bridge.py
python3 -B ground.py
python3 -B native.py
python3 -B bank.py >"$tmp/bank.json"
cmp data/bank.json "$tmp/bank.json"
python3 -B spectrum.py
python3 -B state_native.py
python3 -B rays.py
python3 -B clifford.py
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 31'

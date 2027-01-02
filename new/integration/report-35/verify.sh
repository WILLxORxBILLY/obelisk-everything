#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE LEAN_PATH OB_PATH
export OPENBLAS_NUM_THREADS=1
export LC_ALL=C.UTF-8 PYTHONDONTWRITEBYTECODE=1
test -x "$OBELISK"
python3 -c 'import sys,numpy;print(sys.version,numpy.__version__)'
lean --version
node --version
sha256sum -c --quiet inputs/sha256
python3 -B lean_rows.py
python3 -B derive.py
python3 -B derive.py --second
bash formal.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for p in audit verify spectrum physical force beyond;do python3 -B "$p.py";done
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 35'

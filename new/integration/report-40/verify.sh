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
for name in rates shared direct force; do python3 -B "$name.py"; done
python3 -B algebra.py 8 28 32
for r in 8 28; do python3 -B exclude.py 32 "$r"; done
python3 -B adjoint.py
bash formal.sh
node --check web/app.js
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export PLATES="$work/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 40'

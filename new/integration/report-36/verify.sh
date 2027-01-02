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
unset ROUND
python3 -c 'import sympy,flint,scipy;print(sympy.__version__,flint.__version__,scipy.__version__)'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B algebra.py 8 16 20 23 24 25 26 28 32
python3 -B force.py
python3 -B transport.py
python3 -B control.py
bash formal.sh
python3 -B exclude.py 20 16 &
one=$!
python3 -B exclude.py 23 16
wait "$one"
python3 -B exclude.py 24 20 &
two=$!
python3 -B exclude.py 25 20
wait "$two"
python3 -B audit.py 26 20 R &
one=$!
python3 -B audit.py 28 24 R &
two=$!
python3 -B audit.py 32 8
wait "$one"
wait "$two"
(cd repeat; python3 -B ../exclude.py 25 20;python3 -B ../audit.py 26 20 R)
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 36'

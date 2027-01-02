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
unset WRITE
export M=$tmp
python3 -B algebra.py 8 9 20 26 28 32
python3 -B force.py
python3 -B spectral.py
python3 -B mixture.py
python3 -B lean_control.py
bash formal.sh
bash fifth.sh &
a=$!
python3 -B audit.py 32 8 &
b=$!
python3 -B exclude.py 32 8
python3 -B exclude.py 32 28
wait "$b"
python3 -B exclude.py 32 9 &
c=$!
python3 -B exclude.py 26 20
wait "$a"; wait "$c"
python3 -B adjoint.py
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 37'

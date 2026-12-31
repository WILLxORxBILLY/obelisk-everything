#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
python3 -B prices.py
python3 -B pathn.py
python3 -B routes.py
python3 -B potential.py
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' ./*.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Path.lean
lean -j2 -DwarningAsError=true Sparse.lean
python3 -B native.py
python3 -B ../../boundary/native.py PathReturn.obl SparseReturn.obl SixReturn.obl

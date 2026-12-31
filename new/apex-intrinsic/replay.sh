#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 --version
python3 -c "import sympy;print('SymPy',sympy.__version__)"
python3 verify.py
python3 algebra.py
lean --version
log=$(lean Seam.lean)
echo "$log"
[[ $(echo "$log" | grep -c "does not depend on any axioms") -eq 8 ]]
python3 native_check.py "${B:?Set B to the path of obelisk-lang}" ${ORIGIN_CONTROLS:+"$ORIGIN_CONTROLS"}
if [[ ${CHECK_UI:-0} == 1 ]]; then python3 browser_check.py; fi

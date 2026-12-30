#!/usr/bin/env bash
# From the report directory, with B set as described in README.md.
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="../capacity:..:${PYTHONPATH:-}"
export OPENBLAS_NUM_THREADS=1
: "${B:?Set B to the pinned obelisk-lang executable}"
python3 -B - <<'PY'
import sys,numpy,scipy,sympy,flint
print(sys.version.split()[0],numpy.__version__,scipy.__version__,sympy.__version__,flint.__version__)
PY
for file in primal mixture coupled dual defect; do
    python3 -B "$file.py"
done
python3 -B audit_dual.py | diff -u certificates/audit-dual.log -
python3 -B crosscheck.py | diff -u certificates/crosscheck.log -
python3 -B audit48.py | diff -u certificates/audit48.log -
# Rust debug builds embed absolute paths. Record this build's hash and
# compare every source hash and judgment, excluding only the executable hash.
sha256sum "$B"
bash finite.sh | sed '2d' | diff -u <(sed '2d' certificates/finite.log) -
python3 -B build.py
echo 'Certificates, numerical fixtures, finite controls and offline page rebuilt'

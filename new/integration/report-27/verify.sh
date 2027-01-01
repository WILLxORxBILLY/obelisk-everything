#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8 PYTHONDONTWRITEBYTECODE=1
test -x "$OBELISK"
python3 -c 'import sys,sympy,numpy,flint;print(sys.version,sympy.__version__,numpy.__version__,flint.__version__)'
lean --version
node --version
sha256sum -c --quiet inputs/sha256
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Mirror.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Mirror.lean
python3 -B mutate.py
python3 -B native.py
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
(cd inputs;python3 -B audit48.py | tee "$tmp/primal";cmp "$tmp/primal" certificates/audit48.log
python3 -B audit_dual.py | tee "$tmp/dual";cmp "$tmp/dual" certificates/audit-dual.log)
for f in limits spectrum groups access;do
    python3 -B "$f.py" >"$tmp/$f.json"
    cmp "$tmp/$f.json" "data/$f.json"
    echo "REPRODUCED $f"
done
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 27'

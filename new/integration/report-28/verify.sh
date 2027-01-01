#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8 PYTHONDONTWRITEBYTECODE=1
test -x "$OBELISK"
python3 -c 'import sys,sympy,numpy;print(sys.version,sympy.__version__,numpy.__version__)'
lean --version
node --version
sha256sum -c --quiet inputs/sha256
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Mirror.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Mirror.lean
python3 -B mutate.py
python3 -B native.py
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in writer compiler trace qubit rank;do
    python3 -B "$f.py" >"$tmp/$f.json"
    target=$f; if [[ "$f" = compiler ]];then target=words;fi
    cmp "$tmp/$f.json" "data/$target.json"
    echo "REPRODUCED $f"
done
node --check web/app.js
export PLATES="$tmp/plates"
python3 -B render.py "$@"
echo 'PASS · Integration 28'

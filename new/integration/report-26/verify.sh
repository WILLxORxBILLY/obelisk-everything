#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8
test -x "$OBELISK"
python3 --version
lean --version
node --version
sha256sum -c inputs/sha256
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Mirror.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Mirror.lean
for f in mutate law ends bench synth routes front check native;do python3 -B "$f.py";done
node --check web/cad.js
node --check web/app.js
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export PLATES="$tmp/plates"
python3 -B render.py "$@"
if [[ " $* " == *' --cad '* ]];then
  GEOMETRY="$tmp" python3 -B model/assembly.py
  python3 -B model/check.py "$tmp"
fi
echo 'PASS · Integration 26'

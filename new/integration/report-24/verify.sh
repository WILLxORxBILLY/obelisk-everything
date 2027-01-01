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
node inputs/rollback.js | cmp - inputs/rollback.txt
cat inputs/rollback.txt
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Transfer.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Transfer.lean
for f in mutate front stream actor system24 joint reread audit native build;do python3 -B "$f.py";done
if [[ "$*" == --render ]];then python3 -B render.py;fi
echo 'PASS · Integration 24'

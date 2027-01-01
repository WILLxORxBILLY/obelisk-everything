#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE PYTHONPATH LEAN_PATH OB_PATH
export LC_ALL=C.UTF-8
test -x "$OBELISK"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
export CORE="$work/finite"
python3 --version
lean --version
node --version
"${SWIFTC:-swiftc}" --version
sha256sum -c inputs/sha256
bash core/build.sh "$CORE"
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Balance.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Balance.lean
for f in mutate inventory compiler fixture audit native;do python3 -B "$f.py";done
python3 -B render.py "$@"
echo 'PASS · Integration 25'

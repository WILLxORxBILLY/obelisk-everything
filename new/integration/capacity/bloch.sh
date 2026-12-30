#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${B:?Set B to the pinned obelisk-lang executable from replay.sh}"
export B
test -x "$B"
lean --version | grep -F 'version 4.36.0'
python3 --version
sha256sum capacity/{Bloch.lean,Bloch.obl,bloch.py,obstruction.py} native.py
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' capacity/Bloch.lean; then exit 1; fi
lean -j2 -DwarningAsError=true capacity/Bloch.lean
python3 -B -c 'from native import replay,Path; replay(Path("capacity/Bloch.obl"))'
python3 -B capacity/bloch.py | diff -u logs/bloch.txt -
python3 -B capacity/obstruction.py | diff -u logs/obstruction.txt -
echo 'all Bloch checks passed'

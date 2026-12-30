#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${B:?Set B to the pinned obelisk-lang executable from replay.sh}"
export B
lean --version | grep -F 'version 4.36.0'
python3 --version
sha256sum capacity/{Order.lean,Order.obl,bloch.py,graph-vector.txt,coherent.py,curvature.py} native.py
lean -j2 -DwarningAsError=true capacity/Order.lean
python3 -B -c 'from native import replay,Path; replay(Path("capacity/Order.obl"))'
python3 -B capacity/coherent.py | diff -u logs/coherent.txt -
python3 -B capacity/curvature.py | diff -u logs/curvature.txt -
echo 'both arithmetic certificates matched'

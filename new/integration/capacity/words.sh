#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${B:?Set B to the pinned obelisk-lang executable from replay.sh}"
export B
lean --version | grep -F 'version 4.36.0'
python3 -c 'import sympy,sys; print(sys.version, sympy.__version__)'
sha256sum capacity/{Words.lean,Words.obl,words.py,compact.py,compact.txt} native.py
lean -j2 -DwarningAsError=true capacity/Words.lean
python3 -B -c 'from native import replay,Path; replay(Path("capacity/Words.obl"))'
python3 -B capacity/words.py
python3 -B capacity/compact.py | diff -u logs/compact.txt -
echo 'compact certificate matched'

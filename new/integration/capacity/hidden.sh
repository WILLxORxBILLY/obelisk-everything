#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${B:?Set B to the full path of obelisk-lang from replay.sh}"
export B
test -x "$B"
lean --version | grep -F 'version 4.36.0'
python3 --version
sha256sum capacity/{Hidden.lean,Hidden.obl,hidden_check.py} native.py
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' capacity/Hidden.lean; then exit 1; fi
lean -j2 -DwarningAsError=true capacity/Hidden.lean
python3 -B -c 'from native import replay,Path; replay(Path("capacity/Hidden.obl"))'
python3 -B capacity/hidden_check.py
echo 'all hidden-predecessor checks passed'

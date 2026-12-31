#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="..:../capacity:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
lean --version
sha256sum "$B" Service.lean Header.txt Direct.obl Prepared.obl Tour.obl
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Service.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Service.lean
python3 -B native15.py
python3 -B Tour.py

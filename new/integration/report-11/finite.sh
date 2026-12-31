#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="..:../capacity:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
lean --version
sha256sum "$B" FourPath.lean FourPath.obl
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' FourPath.lean; then exit 1; fi
lean -j2 -DwarningAsError=true FourPath.lean
python3 -B native11.py

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="..:../capacity:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
lean --version
python3 -B lean14.py
sha256sum "$B" Price.lean Stream4.obl Stream6.obl
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Price.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Price.lean
python3 -B native14.py

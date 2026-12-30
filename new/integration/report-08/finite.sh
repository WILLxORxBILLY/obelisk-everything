#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="..:../capacity:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
lean --version
sha256sum "$B" Operational.lean Operational.obl
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Operational.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Operational.lean
python3 -B -c 'from native import replay,Path; replay(Path("Operational.obl"))'

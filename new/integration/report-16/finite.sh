#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONPATH="..:../capacity:${PYTHONPATH:-}"
: "${B:?Set B to the pinned obelisk-lang executable}"
export B
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
lean --version
sha256sum "$B" PairFold.lean Price.lean Evidence.obl
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Price.lean PairFold.lean; then exit 1; fi
lean -j2 -DwarningAsError=true -o "$work/PairFold.olean" PairFold.lean
lean -j2 -DwarningAsError=true Price.lean
python3 -B native16.py

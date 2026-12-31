#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE LEAN_PATH OB_PATH
: "${OBELISK:?Set OBELISK to the obelisk-lang executable}"
export LC_ALL=C.UTF-8
python3 -B --version
lean --version
sha256sum -c inputs/pins.txt
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Joint.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Joint.lean
for f in audit frontier thresholds witness native20;do python3 -B "$f.py";done
echo 'PASS · 12 supporting Lean theorems, five mathematical replays and 9 native judgments with individual reversals'

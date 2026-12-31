#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Export absolute path of the pinned obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 -B audit.py
python3 -B ../../boundary/native.py Five.obl Quotient.obl Three.obl Four.obl Update.obl Joint.obl
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Move.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Move.lean | tee lean.log
if grep -q 'sorryAx' lean.log; then exit 1; fi

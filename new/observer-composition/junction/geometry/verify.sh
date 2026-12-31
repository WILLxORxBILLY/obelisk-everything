#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
sha256sum --check --quiet sources.sha256
if [[ "${CHECK_REFS:-0}" == 1 ]];then
    for source in Area.md Transport.md; do
        git show "05f968ac3ff4eae628b3183975ecf84b255c3e3a:new/entropy-geometric-frontier-20261228/triangle/$source" | cmp - "sources/$source"
    done
fi
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Geometry.lean; then exit 1;fi
lean -j2 -DwarningAsError=true Geometry.lean
python3 -B ../../boundary/native.py Cross.obl
python3 -B check.py
python3 -B probe.py

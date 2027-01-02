#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
# Only Covers is imported from UnifiedDots by the dictionary.
{ echo 'import Std';sed -n '37p;267,268p' inputs/lean/UnifiedDots.lean;echo 'end ObeliskUnified';} >"$work/UnifiedDots.lean"
cp inputs/lean/ForceDictionary.lean "$work"
(cd "$work";lean -o UnifiedDots.olean UnifiedDots.lean; lean -o ForceDictionary.olean ForceDictionary.lean)
cmp inputs/lean/ForceDictionary.lean "$work/ForceDictionary.lean"
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Core.lean Residual.lean;then exit 1;fi
lean -DwarningAsError=true -j2 Core.lean
lean -DwarningAsError=true -j2 Residual.lean
python3 -B mutate.py

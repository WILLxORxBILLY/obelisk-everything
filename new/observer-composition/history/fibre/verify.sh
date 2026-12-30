#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Peel.lean; then exit 1; fi
out=$(lean -j2 -DwarningAsError=true Peel.lean)
printf '%s\n' "$out"
if grep -q sorryAx <<< "$out"; then exit 1; fi
python3 -B audit.py

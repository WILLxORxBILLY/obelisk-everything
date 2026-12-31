#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
export OPENBLAS_NUM_THREADS=1
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Panel.lean Borrow.lean; then exit 1; fi
sha256sum Panel.lean Borrow.lean Echo6.obl Echo8.obl packet/*
bash panel.sh > "$work/panel.log"
diff -u certificates/panel.log "$work/panel.log"
cat "$work/panel.log"
(cd packet && node certification-check.mjs | diff -u certification-checks.json -)
lean -j2 -DwarningAsError=true Borrow.lean
for src in pilots forest price extremal; do python3 -B "$src.py"; done
echo 'Report 18 · 15 supporting Lean statements, 14 native judgments plus individual reversals and four pinned peer replays passed'

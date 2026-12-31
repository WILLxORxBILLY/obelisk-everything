#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export LC_ALL=C.UTF-8
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
node --version
python3 -B --version
g++ -dumpfullversion
lean --version
sha256sum --check certificates/pins.txt
node ../report-18/packet/quadratic-check.mjs >"$work/peer"
cmp "$work/peer" ../report-18/packet/quadratic-checks.json
cmp "$work/peer" certificates/pinned.json
echo 'Pinned Node output byte-identical'
if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' Acquisition.lean Pairs.lean; then exit 1; fi
lean -j2 -DwarningAsError=true Acquisition.lean
lean -j2 -DwarningAsError=true Pairs.lean
for f in audit seal verify6 fixed small walk pairs;do python3 -B "$f.py";done
echo "PASS · mathematical controls, 26 Lean statements and seven exact replays"

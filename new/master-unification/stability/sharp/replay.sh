#!/usr/bin/env bash
set -euo pipefail
reader=$(realpath "${1:?supply obelisk-lang executable}")
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B build.py "$reader" "$tmp" | diff -u checks.log -
diff -r data "$tmp"
lean -DwarningAsError=true Sector.lean | diff -u lean.log -
echo 'PASS sharp balance, signed terminal bank, slow mode, interval controls and fourteen Lean components'

#!/usr/bin/env bash
set -euo pipefail
reader=$(realpath "${1:?supply obelisk-lang executable}")
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B audit.py "$reader" "$tmp" | diff -u checks.log -
diff -r data "$tmp"
lean -DwarningAsError=true Cut.lean | diff -u lean.log -
echo "PASS return boundary, two charts, 508 judgments, six Lean components"

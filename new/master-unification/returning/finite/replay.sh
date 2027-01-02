#!/usr/bin/env bash
set -euo pipefail
reader=$(realpath "${1:?supply obelisk-lang executable}")
lean=$(command -v "${2:-lean}")
lean=$(realpath "$lean")
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B route.py "$reader" "$tmp" | diff -u route.log -
diff -r data "$tmp"
"$lean" -DwarningAsError=true Lock.lean | diff -u lean.log -
echo 'Packet recurrence, E/U programs, opposite controls and Lean passed'

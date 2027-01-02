#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${PYTHON:=python3}"
: "${LEAN:=lean}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
"$PYTHON" -B check.py >"$tmp/check.log"
cmp check.log "$tmp/check.log"
"$LEAN" -j1 Core.lean >"$tmp/lean.log"
cmp lean.log "$tmp/lean.log"
cat "$tmp/check.log" "$tmp/lean.log"
echo 'Report 200 verified'

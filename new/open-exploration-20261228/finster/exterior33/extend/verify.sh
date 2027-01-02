#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py
python3 -B replay.py
lean -j1 Core.lean
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B render.py "$tmp/264.png"
cmp 264.png "$tmp/264.png"

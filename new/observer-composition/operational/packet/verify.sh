#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
if grep -nE '\b(sorry|admit|axiom|native_decide)\b' Parity.lean; then exit 1; fi
python3 -B packet.py
python3 -B hardware.py
proof=$(lean -j2 -DwarningAsError=true Parity.lean)
printf '%s\n' "$proof"
if grep -q sorryAx <<< "$proof"; then exit 1; fi
python3 -B ../../boundary/native.py Packet.obl
echo 'Packet verification passed.'

#!/bin/bash
# Builds Bit, Start, State in order (Lean 4.15.0, core). Written by the framework session. Usage: build.sh LEAN
set -u; L="$1"; H="$(cd "$(dirname "$0")" && pwd)"; T="$(mktemp -d)"; cp "$H"/Bit.lean "$H"/Start.lean "$H"/State.lean "$T"/; cd "$T" || exit 1
for f in Bit Start State; do out=$(LEAN_PATH="$T" "$L" -o "$f.olean" "$f.lean" 2>&1) || { echo "$out"; exit 1; }; echo "$out" | grep -q "error\|sorryAx" && { echo "$out"; exit 1; }; done
rm -rf "$T"; exit 0

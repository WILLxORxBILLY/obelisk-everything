#!/bin/bash
# Build UpdateForm and PairLaw as modules in a scratch folder and check TraceTurn.lean against them.
# Usage: bash lean/build_traceturn.sh SCRATCH_DIR  (needs Lean 4 on PATH, e.g. via elan).
set -e
K="$(mkdir -p "${1:?scratch dir}" && cd "$1" && pwd)"; HERE="$(cd "$(dirname "$0")" && pwd)"
cp "$HERE/UpdateForm.lean" "$HERE/PairLaw.lean" "$HERE/TraceTurn.lean" "$K/"
cd "$K"
lean -o UpdateForm.olean UpdateForm.lean > /dev/null 2>&1
lean -o PairLaw.olean PairLaw.lean > /dev/null 2>&1
echo "-- lean/TraceTurn.lean (imports UpdateForm, PairLaw):"
LEAN_PATH="$K:$(lean --print-libdir)" lean TraceTurn.lean 2>&1 | grep -v canonicalize

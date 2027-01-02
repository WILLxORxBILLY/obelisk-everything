#!/bin/bash
# Build the register kernel (Obelisk/Recovery.lean, Fundamental.lean) into a scratch folder, rerun it,
# and check Distinction.lean against it.  Usage: bash lean/build_kernel.sh SCRATCH_DIR  (from the folder
# beal-pickup-20261223; needs Lean 4 on PATH, e.g. via elan).
set -e
K="$(mkdir -p "${1:?scratch dir}" && cd "$1" && pwd)"; HERE="$(cd "$(dirname "$0")" && pwd)"; R="$HERE/../../20261222-repo-obelisk-obl-foundations"
mkdir -p "$K/Obelisk"
cp "$R/sources/obelisk-v7/core/Obelisk/Recovery.lean" "$K/Obelisk/"
cp "$R/fundamental-9d56c052/lean/Fundamental.lean" "$K/"
LP="$K:$(lean --print-libdir)"
(cd "$K" && lean -o Obelisk/Recovery.olean Obelisk/Recovery.lean 2>&1 | grep -v canonicalize || true)
echo "-- rerun of fundamental-9d56c052/lean/Fundamental.lean (register kernel):"
(cd "$K" && LEAN_PATH="$LP" lean -o ObeliskFundamental.olean Fundamental.lean 2>&1 | grep -v canonicalize)
echo "-- lean/Distinction.lean:"
cp "$HERE/Distinction.lean" "$K/" && (cd "$K" && LEAN_PATH="$LP" lean Distinction.lean 2>&1 | grep -v canonicalize)

#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pins=$(realpath "$1")
work=$(realpath -m "$2")
mkdir -p "$work"
export PYTHONDONTWRITEBYTECODE=1 CARGO_TARGET_DIR="$work/target" OPENBLAS_NUM_THREADS=1
(cd "$pins"; sha256sum --quiet -c -) <INPUTS.sha256
python3 -V
rustc --version
lean --version
cargo build --locked --quiet --manifest-path "$pins/w/fundamental/rust/Cargo.toml"
python3 native.py "$work/target/debug/obelisk-lang" "$pins" "$work/bank"
diff -r data "$work/bank"
lean Window.lean | tee "$work/lean.log"
if grep -E 'sorryAx|warning:|error:' "$work/lean.log"; then exit 1; fi
python3 ladder.py > "$work/coefficients.txt"
cmp coefficients.txt "$work/coefficients.txt"
python3 audit.py
python3 seam.py > "$work/seam.csv"
cmp seam.csv "$work/seam.csv"
python3 quadrature.py
python3 nodes.py "$work/nodes.csv"
cmp nodes.csv "$work/nodes.csv"
echo 'PASS native receipts and duplicate fault, Lean components, audit, both numerical tables'

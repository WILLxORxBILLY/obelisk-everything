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
python3 native.py "$work/target/debug/obelisk-lang" "$work/selection"
diff -r data "$work/selection"
lean Diamond.lean | tee "$work/diamond.log"
if grep -E 'sorryAx|warning:|error:' "$work/diamond.log"; then exit 1; fi
python3 audit.py
python3 plate.py "$work"
cmp sea.svg "$work/sea.svg"
cmp atlas.html "$work/atlas.html"
echo 'PASS including expected native exit 2, Lean components, independent controls and regenerated atlas'

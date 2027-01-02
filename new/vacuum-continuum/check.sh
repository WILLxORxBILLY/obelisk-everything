#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
pins=$(realpath "${1:-inputs}")
work=$(realpath -m "${2:-check-out}")
mkdir -p "$work"
export PYTHONDONTWRITEBYTECODE=1 CARGO_TARGET_DIR="$work/target"
(cd "$pins"; sha256sum --quiet -c -) <INPUTS.sha256
python3 -V
rustc --version
lean --version
cargo build --locked --quiet --manifest-path "$pins/w/fundamental/rust/Cargo.toml"
python3 "$pins/transfer.py" "$pins"
python3 verify.py "$pins" "$work/target/debug/obelisk-lang" "$work/native"
diff -r data "$work/native"
python3 audit.py
lean Cut.lean | tee "$work/lean.log"
if grep -E 'sorryAx|warning:|error:' "$work/lean.log"; then exit 1; fi
echo 'PASS including expected exit 2 on both broken runs'

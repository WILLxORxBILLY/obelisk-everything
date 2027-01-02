#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=$PWD
src=$base/../observable-act/Atlas/src
export PYTHONPATH="$base/../physical-bridge" OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
export FINITE=$work/finite CARGO_TARGET_DIR=$work/build OBL=$work/build/debug/obelisk-lang
python3 --version; rustc --version; lean --version; "${SWIFTC:-swiftc}" --version
bash "$src/core/build.sh" "$FINITE"
cargo build --locked --quiet --manifest-path "$src/engine/w/fundamental/rust/Cargo.toml"
cp residual.py Witness.lean "$work"
python3 sites.py
cd "$work"
lean Witness.lean > Witness.log
cmp Witness.log "$base/Witness.log"
python3 residual.py
diff -qr "$base/data" data
echo "PASS Rust, Swift Core, Lean and integer certificates"

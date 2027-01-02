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
cp acquire.py exposure.py choice.py single.py normal.py universal.py history.py Gate.lean "$work"
cd "$work"
lean Gate.lean > Gate.log
cmp Gate.log "$base/Gate.log"
for study in acquire exposure choice single normal universal history;do python3 "$study.py";done
diff -qr "$base/data" data
echo 'PASS Rust, Swift Core, Lean, contact, selection, synthesis and all tours'

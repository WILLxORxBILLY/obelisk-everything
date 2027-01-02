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
cp actions.py births.py past.py witness.py local.py origins.py First.lean "$work"
cd "$work"
lean First.lean > First.log
cmp First.log "$base/First.log"
for study in actions births past witness local origins;do python3 "$study.py";done
diff -qr "$base/data" data
echo 'PASS native, Core, Lean, all source orders under test, triangle readings and local bounds'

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
cp native.py orders.py collective.py rolling.py audit.py feedback.py trace.cpp Self.lean "$work"
cd "$work"
lean Self.lean > Self.log
cmp Self.log "$base/Self.log"
g++ --version | head -1
g++ -std=c++20 -O3 trace.cpp -o trace
for study in native orders collective rolling audit feedback;do python3 "$study.py";done
diff -qr "$base/data" data
echo "PASS native, Core, Lean, orders, traces, aggregate and feedback"

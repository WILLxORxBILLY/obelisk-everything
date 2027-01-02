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
cp swap.py ancestry.py clock.py ports.py force_order.py frontier.py Order.lean ../act-identity/First.lean "$work"
cd "$work"
lean -o First.olean First.lean > First.log
cmp First.log "$base/../act-identity/First.log"
LEAN_PATH=. lean Order.lean > Order.log
cmp Order.log "$base/Order.log"
for study in swap ancestry ports clock frontier force_order;do python3 "$study.py";done
diff -qr "$base/data" data
echo 'PASS native, Core, Lean, reversals, ancestry, rings, frame queries and recovery chains'

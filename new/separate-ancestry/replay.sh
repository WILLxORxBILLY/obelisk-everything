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
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/study" "$work/intrinsic-order/data"
cp ../intrinsic-order/data/{tree,frontPorts,frontFull}.json "$work/intrinsic-order/data/"
cp ../intrinsic-order/swap.py audit.py fork.py limits.py probe.py prepare.py carrier.py incidence.py Carry.lean "$work/study"
cd "$work/study"
lean Carry.lean > Carry.log
cmp Carry.log "$base/Carry.log"
for study in audit fork limits probe prepare carrier incidence;do python3 "$study.py";done
diff -qr "$base/data" data
echo 'PASS native, Core, Lean, ancestral access, preparation, carrier and hidden transfers'

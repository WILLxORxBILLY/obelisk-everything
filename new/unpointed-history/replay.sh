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
cp ../intrinsic-order/swap.py ../last-global-bit/{acquire,layers}.py discover.py native.py classification.py margin.py hidden.py tags.py noorigin.py sourcecost.py Origin.lean "$work"
cd "$work"
lean Origin.lean > Origin.log
cmp Origin.log "$base/Origin.log"
for step in discover native classification margin hidden tags noorigin sourcecost;do python3 "$step.py";done
# Independent historical calibration only after every main result.
python3 -c "import acquire as a; d,c,_=a.load(); a.prepare(); D,C,_=a.load(); assert d['rows']==D['rows'] and c==C"
diff -qr "$base/data" data
echo 'PASS native, Lean, Swift Core, exact response census, loss bounds, controllers and origins'

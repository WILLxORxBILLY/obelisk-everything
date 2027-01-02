#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=$PWD
src=$base/../observable-act/Atlas/src
export PYTHONPATH="$base/../physical-bridge" OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
export FINITE=$work/finite CARGO_TARGET_DIR=$work/build OBL=$work/build/debug/obelisk-lang
python3 --version;rustc --version;lean --version;"${SWIFTC:-swiftc}" --version
python3 -c 'import numpy,sympy;print(numpy.__version__,sympy.__version__)'
bash "$src/core/build.sh" "$FINITE"
cargo build --locked --quiet --manifest-path "$src/engine/w/fundamental/rust/Cargo.toml"
cp *.py Start.lean "$work"
cd "$work"
python3 "$PYTHONPATH/source.py"
for f in probes synth orbits battery real margin ternary zero;do python3 "$f.py";done
lean Start.lean > Start.log
cmp Start.log "$base/Start.log"
diff -qr "$base/data" data
echo "PASS engine rebuild, native controls, formulas, signed orbit, panel bounds, kernel, marginals and Lean log"

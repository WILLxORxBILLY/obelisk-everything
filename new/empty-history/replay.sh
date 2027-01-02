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
cp *.py Empty.lean Blocks.lean "$work"
cd "$work"
python3 "$PYTHONPATH/source.py"
for f in derive search audit history selection memory returns;do python3 "$f.py";done
for f in certificates mixed;do g++ -O3 -std=c++17 "$base/$f.cpp" -o "$f";done
python3 certificates.py;python3 parity.py
lean Empty.lean > Empty.log
cmp Empty.log "$base/Empty.log"
lean Blocks.lean > Blocks.log
cmp Blocks.log "$base/Blocks.log"
diff -qr "$base/data" data
echo "PASS engine rebuild, native controls, graph closure, paths, memory, panel bounds, mixed probes and Lean log"

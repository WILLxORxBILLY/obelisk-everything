#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=$PWD
src=$base/../observable-act/Atlas/src
export OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
echo "Working in $work"
export FINITE=$work/finite CARGO_TARGET_DIR=$work/build OBL=$work/build/debug/obelisk-lang
bash "$src/core/build.sh" "$FINITE"
cargo build --locked --quiet --manifest-path "$src/engine/w/fundamental/rust/Cargo.toml"
cp -r *.py lab.template Echo.lean peer "$work"
cd "$work"
python3 source.py
python3 peer.py &
pid=$!
python3 exact.py
python3 echo.py
python3 finite.py
python3 circuit.py
python3 lab.py
lean Echo.lean > Echo.log
wait "$pid"
diff -qr "$base/data" data
for f in One.cir Three.cir Lab.html Echo.log;do cmp "$base/$f" "$f";done
echo "PASS. Regenerated all native, Core, Lean, arithmetic, circuit and browser data."

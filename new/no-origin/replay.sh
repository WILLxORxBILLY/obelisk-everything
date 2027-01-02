#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=$PWD
src=$base/../observable-act/Atlas/src
export PYTHONPATH="$base/../physical-bridge" OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
export FINITE=$work/finite CARGO_TARGET_DIR=$work/build OBL=$work/build/debug/obelisk-lang
python3 --version; rustc --version; lean --version; "${SWIFTC:-swiftc}" --version; g++ --version | head -1
bash "$src/core/build.sh" "$FINITE"
cargo build --locked --quiet --manifest-path "$src/engine/w/fundamental/rust/Cargo.toml"
cp *.py *.cpp Boundary.lean "$work"
cd "$work"
lean Boundary.lean > Boundary.log
cmp Boundary.log "$base/Boundary.log"
for f in audit census price frozen;do g++ -O3 -march=native -std=c++20 "$f.cpp" -o "$f"; done
g++ -O3 -std=c++20 -fPIC -shared embed.cpp -o embed.so
python3 law.py
./census < data/rule.txt > census.txt
./audit < census.txt > data/audit.txt
python3 shape.py census.txt
for f in past onset acquire;do python3 "$f.py";done
python3 pair.py data/options.txt
python3 freeze.py
python3 orientation.py
diff -qr "$base/data" data
echo "PASS native, Swift Core, independent census, two panel searches, orientation, Lean"

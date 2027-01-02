#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
echo "$d"
build=$(realpath "${1:?absolute path of prepared build}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite" LEAN_PATH="$build"
export PYTHONPATH=.:../discovery-marker:../force-discovery:../discovery-uniform:../discovery-nonlinear:../discovery-free:../discovery-care:../discovery-speed:../discovery-compact
sha256sum --quiet -c SHA256SUMS
FINITE="$CORE" DEST="$d/origin" python3 -B ../discovery-uniform/sources/blueprint-demand33/compiler/demand.py > "$d/origin.log"
cmp ../discovery-uniform/deploy/raw.bin "$d/origin/generated/derived.bin"
lean ChainFlag.lean | diff -u ChainFlag.log -
lean Charge.lean |diff -u Charge.log -
lean ReadCost.lean | diff -u ReadCost.log -
OUT="$d/ports" python3 -B replay_port.py
cmp state/port.json "$d/ports/port.json"
python3 -B obstruction.py "$d/ports/LocalGeometry0.obl" | diff -u state/obstruction.log -
OUT="$d/fixed" python3 -B panel.py "$d/ports/LocalGeometry0.obl" | diff -u state/panel.log -
for p in Fixed.obl Fixed.receipt.json; do cmp "state/$p" "$d/fixed/$p"; done
OUT="$d/states" python3 -B identify.py "$d/ports/LocalGeometry0.obl"
for p in policy.json Adaptive.obl Adaptive.receipt.json; do cmp "state/$p" "$d/states/$p";done
OUT="$d/turns" python3 -B turn.py
diff -qr turns "$d/turns"
for i in 3 4 5;do python3 -B search.py "$i";done |diff -u search.log -
OUT="$d/proof" python3 -B check.py
diff -qr proof "$d/proof"
for i in census five second; do g++ -std=c++17 -O3 -march=native "$i.cpp" -o "$d/$i";done
"$d/census" |diff -u spaces.txt -
OUT="$d/inverses" python3 -B inverse.py
diff -qr inverses "$d/inverses"
python3 -B replay_inverse.py
"$d/five" >"$d/five.txt"
"$d/second" <"$d/five.txt" >"$d/survive"
(cd "$d"; sha256sum --quiet -c -) <extended.sha256
OUT="$d/guard" python3 -B guard.py
OUT="$d/guard" python3 -B mask_bound.py
diff -qr guard "$d/guard"
mkdir "$d/joint"
OUT="$d/joint" bash joint.sh
diff -qr joint "$d/joint"
python3 -B flip.py
mkdir "$d/bench"
python3 -B price.py "$d/bench"
cmp bench/body.h "$d/bench/body.h"
python3 -B plots.py
python3 -B stateplot.py
sha256sum --quiet -c SHA256SUMS
echo 'Replay complete'

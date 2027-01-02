#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build=$(realpath "${1:?absolute path to pinned build}")
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang" CORE="$build/finite" LEAN_PATH="$build"
export PYTHONPATH=.:../discovery-nonlinear:../discovery-free:../discovery-care:../discovery-speed:../discovery-compact:../discovery-marker:../force-discovery:../discovery-self
export F="$PWD/deploy/raw.bin" PEER="$PWD/sources/Controller.json"
d=$(mktemp -d)
echo "$d"
sha256sum --quiet -c SHA256SUMS
cmp "$F" ../discovery-marker/machine/raw.bin
FINITE="$CORE" DEST="$d/origin" python3 -B sources/blueprint-demand33/compiler/demand.py > "$d/demand.log"
cmp "$F" "$d/origin/generated/derived.bin"
cmp sources/demand.log "$d/demand.log"
for p in Depth Charge Projection Packing;do lean "$p.lean" | diff -u "$p.log" -;done
for pair in "depth proof" "encode encoder" "bank banks" "lift lifted" "acquire access" "primes access" "adaptive access" "rounds access";do
    read -r p name <<< "$pair"
    mkdir -p "$d/$name"
    OUT="$d/$name" python3 -B "$p.py"
done
for name in proof encoder banks lifted access;do diff -qr "$name" "$d/$name";done
python3 -B emitter.py "$d/fixed.py"
cmp fixed.py "$d/fixed.py"
python3 -B portable.py "$d/build.py"
cmp deploy/build.py "$d/build.py"
python3 -B prep.py "$d/prep.json"
OUT="$d/timings" python3 -B race.py 8
for h in timings/*.h; do cmp "$h" "$d/$h";done
bash flats.sh | diff -u flats.txt -
python3 -B audit.py
python3 -B atlas.py
python3 -B packing_plot.py
python3 -B bill.py | diff -u bill.json -
sha256sum --quiet -c SHA256SUMS
echo 'Replay complete'

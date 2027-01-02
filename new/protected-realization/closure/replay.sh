#!/bin/sh
set -eu
out=${1:?empty output folder}
reader=${2:?path to built obelisk-lang}
mkdir -p "$out"
export PYTHONDONTWRITEBYTECODE=1
python -c 'import sys; assert __debug__;print("Python",sys.version.split()[0])'
lean --version
lean -s 65536 Select.lean
python ../compiler.py "$out/gates.json"
python ../verify.py "$out/gates.json" "$out/cost.json"
python group.py
python oracle.py "$out/gates.json" "$out/catalog.json"
python nine.py "$out/gates.json" "$out/nine.json"
python native_seed.py "$reader" "$out/native"
python native_seed.py "$reader" "$out/native" nine
python magic.py
python flag.py "$out/flag.json"
python width.py
python present.py "$out"
python plate.py "$out"
echo 'PASS closure replay'

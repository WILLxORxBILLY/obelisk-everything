#!/bin/sh
# From the source directory, pass an output folder and the reader executable.
set -eu
out=${1:?output directory}
reader=${2:?obelisk-lang}
export PYTHONDONTWRITEBYTECODE=1
mkdir -p "$out"
python -c 'import sys, numpy,matplotlib; assert __debug__;print("Python",sys.version.split()[0],"NumPy",numpy.__version__,"Matplotlib",matplotlib.__version__)'
lean --version
lean Components.lean
python bank.py
python compiler.py "$out/gates.json"
python verify.py "$out/gates.json" "$out/cost.json"
python faults.py "$out/gates.json"
python fifteen.py
python orbit.py "$out/orbit.json"
python native.py "$reader" "$out/native"
python atlas.py "$out"
python browser_check.py "$out/atlas.html"
echo 'PASS all checks'

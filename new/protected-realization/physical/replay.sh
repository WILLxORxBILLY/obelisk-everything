#!/bin/sh
set -eu
out=${1:?fresh output directory}
reader=${2:?path to archived obelisk-lang}
mkdir -p "$out"
export PYTHONDONTWRITEBYTECODE=1
python -c 'import sys, numpy, sympy, matplotlib;assert __debug__;print(sys.version.split()[0],numpy.__version__,sympy.__version__,matplotlib.__version__)'
lean --version
lean component.lean
python aperture.py "$out/words.json"
python faces.py
python concentrate.py
python midpoint.py "$out/midpoint.json"
python cube.py "$out/cube.json"
python budget.py "$out/budget.json"
python native.py "$reader" "$out/native"
cmp Square.obl "$out/native/Square.obl"
cmp Factory.obl "$out/native/Factory.obl"
python ../compiler.py "$out/gates.json"
python schedule.py "$out"
python pulsecheck.py "$out"
python plate.py "$out"
echo PASS

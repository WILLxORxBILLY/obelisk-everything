#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
out=${1:?new output directory}
reader=${2:?path to historical reader}
qpython=${3:?python with Qiskit}
mkdir -p "$out"
python -c 'import sys,importlib.metadata as m;assert __debug__;print(sys.version.split()[0],*(m.version(k) for k in ("numpy","matplotlib","playwright")))'
"$qpython" -c 'import qiskit,qiskit_ibm_runtime as r;assert __debug__;print(qiskit.__version__,r.__version__)'
lean --version
lean Pilot.lean
python archive.py "$out"
python native.py "$reader" "$out"
python pilot.py --emit "$out"
python verify.py "$out"
"$qpython" qasm_check.py "$out"
python plate.py "$out"
for f in Parity.obl Rejected.obl portable_X.qasm portable_Z.qasm sweep.csv quarter.csv sign.png sign.svg explorer.html;do cmp "$f" "$out/$f";done
echo 'PASS | historical records only | zero new QPU shots'

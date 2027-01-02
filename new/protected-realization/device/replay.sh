#!/bin/sh
set -eu
out=${1:?empty output folder}
reader=${2:?path to historical obelisk-lang}
mkdir -p "$out"
export PYTHONDONTWRITEBYTECODE=1
python -c 'import sys,importlib.metadata as m;assert __debug__;print(sys.version.split()[0],*(f"{k}={m.version(k)}" for k in ("numpy","scipy","matplotlib","playwright","pytket","pytket-quantinuum","pytket-qir","pyqir")))'
lean --version
lean Ring.lean
python model.py "$out/frame.json"
python native_ring.py "$reader" "$out/native"
cmp PairSign.obl "$out/native/PairSign.obl"
python circuits.py "$out"
python verify_device.py "$out"
python emit.py "$out"
python continuation.py "$out"
python noise.py "$out"
python transfer.py "$out"
python plate.py "$out"
for f in frame.json order.csv manifest.json forecast.json distributed.json extra_costs.json;do cmp "$f" "$out/$f";done
echo PASS

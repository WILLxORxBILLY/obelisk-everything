#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
dest=${1:?output folder}
reader=${2:?historical reader}
qp=${3:?Qiskit python}
lean Access.lean
"$qp" check.py "$reader" "$dest"
python panel.py "$dest"
for f in tile_X.qasm tile_Z.qasm guest.html tile.svg tile.png; do cmp "$f" "$dest/$f"; done
echo 'Offline checks passed. No live run.'

#!/bin/sh
set -eu
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
D=$(mktemp -d)
python3 -B generate.py "${1:?pinned kernel_all.json}" > "$D/tensors"
./build "$D/replay" replay.cpp
python3 -B unpack.py ledger "$D"
"$D/replay" "$D/tensors" "$D/trees" "$D/modes"

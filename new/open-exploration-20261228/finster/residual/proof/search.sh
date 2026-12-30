#!/bin/sh
set -eu
d=$(mktemp -d)
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-4}
python3 -B generate.py "${1:?kernel_all.json}" > "$d/tensors"
python3 -B unpack.py ledger "$d"
./build "$d/search"
for mode in 0 1 2; do
    awk -v m="$mode" '$2==m{print $1}' "$d/modes" > "$d/jobs"
    "$d/search" "$d/tensors" "$((mode-1))" 0 6000000 "$d/$mode.bin" <"$d/jobs" >"$d/$mode.log"
done
python3 -B ledger.py "$d" "$d/out" 0:0 1:1 2:2
echo "Rebuilt in $d/out"

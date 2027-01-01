#!/bin/sh
# Additional verifier. Both inherited complete ledgers are required as well.
set -eu
cd "$(dirname "$0")"
p=$(realpath "$1")
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-3}
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
export TMPDIR="$d"
base=../../residual/proof
cp "$base"/core.h "$base"/run.cpp verify.cpp refine.cpp "$d"
sed 's/constexpr double eps=0x1p-35;/constexpr double eps=0x1p-24;/' "$base/bound.h" >"$d/bound.h"
grep -q 'constexpr double eps=0x1p-24;' "$d/bound.h"
sed '/^int main/,$d' "$base/replay.cpp" >"$d/node.hpp"
python3 -B "$base/unpack.py" "$base/ledger" "$d"
python3 -B "$base/generate.py" "$p/eleven/kernel_all.json" >"$d/tensors"
python3 -B - "$d/full" <<'PY'
from pathlib import Path
import zstandard as z,sys
Path(sys.argv[1]).write_bytes(z.ZstdDecompressor().decompress(Path('delta.zst').read_bytes()))
PY
sh "$base/build" "$d/reader" "$d/verify.cpp"
"$d/reader" "$d/tensors" "$d/trees" "$d/full" >"$d/verify"
cmp "$d/verify" delta.log
cat "$d/verify"
if [ "${REBUILD:-0}" = 1 ]; then
 sh "$base/build" "$d/search" "$d/refine.cpp"
 "$d/search" "$d/tensors" "$d/trees" "$d/fromscratch" >"$d/report"
 cmp "$d/full" "$d/fromscratch"
 tail -1 "$d/report"
fi
python3 -B deform.py "$p" "$d" >"$d/gram"
cmp "$d/gram" gram.log
for a in low high; do
 (cd ../../cells; sh replay.sh "$d/$a.json") >"$d/test"
 cmp "$a.log" "$d/test"
 tail -3 "$d/test"
done
echo 'PASS Gram, interior contact and exterior refinement'

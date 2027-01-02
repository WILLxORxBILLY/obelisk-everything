#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${OBL:?absolute path to original obelisk-lang}" "${CORE:?absolute path to finite core}"
export PYTHONPATH=.:../discovery-feedback:../discovery-37:../force-discovery PYTHONDONTWRITEBYTECODE=1
export OUT=$(mktemp -d)
echo "$OUT"
sha256sum --quiet -c SHA256SUMS
OUT="$OUT/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$OUT/ports/port.json" ../discovery-recursion/state/port.json
src="$OUT/ports/LocalGeometry0.obl"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$OUT/routes.json" ../discovery-37/routes.json
python3 -B ../discovery-feedback/input.py "$src" >"$OUT/input"
bash path.sh
bash direct.sh "$src"
for f in expand prefix menu solve audit sparse flex budget tight count;do
    python3 -B "$f.py" "$src" >"$OUT/$f.log"
    cmp "$OUT/$f.log" "evidence/$f.log"
done
bash lean.sh "$src"
for f in evidence/*;do cmp "$f" "$OUT/${f#evidence/}";done
echo "Both exclusions, policy search, path counts and Lean reproduced"
OUT="$OUT/force" python3 -B force.py "$src"
diff -qr force "$OUT/force"
bash native.sh "$src"
diff -qr native "$OUT/native"
sha256sum --quiet -c SHA256SUMS
echo "All three controllers and native force certificates reproduced"

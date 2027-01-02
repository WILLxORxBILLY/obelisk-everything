set -euo pipefail
cp "$OUT/draft.txt" "$OUT/i4.txt"
python3 -B ../discovery-exact/repair.py "$OUT/ports/LocalGeometry0.obl" |tee "$OUT/native.log"
bash ../discovery-exact/certify.sh

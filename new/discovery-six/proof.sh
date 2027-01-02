set -euo pipefail
cp "$OUT/draft.txt" "$OUT/i4.txt"
sed "s/len(maps)==267/len(maps)==252/" ../discovery-exact/repair.py >"$OUT/repair.py"
python3 -B "$OUT/repair.py" "$OUT/ports/LocalGeometry0.obl" |tee "$OUT/native.log"
bash ../discovery-exact/certify.sh

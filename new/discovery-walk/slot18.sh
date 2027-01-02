set -euo pipefail
python3 -B slot18.py > "$OUT/witness18"
"$OUT/repair" "$OUT/witness18" < "$OUT/instance" > "$OUT/slot18.log"
head -3 "$OUT/slot18.log"

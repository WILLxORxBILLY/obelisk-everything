set -euo pipefail
for i in 12 13 14 15; do
 "$OUT/repair" "$OUT/tour$i" < "$OUT/instance" > "$OUT/return$i.log"
 grep -E '^paths |^[0-9]' "$OUT/return$i.log" |tail -2
done

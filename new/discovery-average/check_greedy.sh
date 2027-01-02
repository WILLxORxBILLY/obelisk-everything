set -euo pipefail
mkdir -p "$OUT/look"
cp "$OUT"/{myopic,greedy.log,greedy.txt} "$OUT/look/"
OUT="$OUT/look" python3 -B greedy_check.py "$1" >"$OUT/myopic-check.log"
tail -1 "$OUT/myopic-check.log"

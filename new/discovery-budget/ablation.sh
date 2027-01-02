# Keep exactly the previous permissible handoff charts. Free only the sixth movement.
set -euo pipefail
src="$1"
parent="$OUT"
export OUT="$parent/fixed"
mkdir -p "$OUT"
cp "$parent/input" "$OUT/input"
cp "$parent/live.ids" "$OUT/keep6"
bash exchange.sh 6
bash audit.sh "$src" 6

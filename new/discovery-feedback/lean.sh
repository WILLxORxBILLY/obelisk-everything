set -euo pipefail
python3 -B subset.py "$1" >"$OUT/subset.log"
lean "$OUT/Game.lean" >"$OUT/Game.log"

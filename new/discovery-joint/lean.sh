set -euo pipefail
python3 -B lean.py "$1"
lean "$OUT/Joint.lean" >"$OUT/Joint.log"

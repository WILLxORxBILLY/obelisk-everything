set -euo pipefail
(cd ../discovery-joint && python3 -B lean.py "$1")
cmp "$OUT/Joint.lean" ../discovery-joint/evidence/Joint.lean
python3 -B formal.py "$1"
lean "$OUT/Stream.lean" >"$OUT/Stream.log" || { tail -25 "$OUT/Stream.log"|cut -c1-160; exit 1; }
tail -5 "$OUT/Stream.log"

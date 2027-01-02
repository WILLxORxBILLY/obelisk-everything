set -euo pipefail
(cd ../discovery-joint && python3 -B lean.py "$1")
cmp "$OUT/Joint.lean" ../discovery-joint/evidence/Joint.lean
python3 -B formal.py "$1"
lean "$OUT/Average.lean" >"$OUT/Average.log" || { tail -22 "$OUT/Average.log"|cut -c1-170; exit 1; }
! grep -E 'sorryAx|error:|warning:' "$OUT/Average.log"
tail -6 "$OUT/Average.log"

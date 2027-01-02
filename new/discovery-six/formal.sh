set -euo pipefail
(cd ../discovery-joint && python3 -B lean.py "$1")
cmp "$OUT/Joint.lean" ../discovery-joint/evidence/Joint.lean
python3 -B formal.py "$1"
lean "$OUT/Budget.lean" >"$OUT/Budget.log" || { tail -22 "$OUT/Budget.log"|cut -c1-170; exit 1; }
! grep -E 'sorryAx|error:|warning:' "$OUT/Budget.log"
tail -6 "$OUT/Budget.log"

set -eu
python3 -B exclusion.py
lean "$OUT/Exclusion.lean" >"$OUT/Exclusion.log"
! grep -E 'sorryAx|error:|warning:' "$OUT/Exclusion.log"
tail -2 "$OUT/Exclusion.log"

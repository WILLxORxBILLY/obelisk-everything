set -eu
python3 -B formal.py
cd "$OUT"
lean Tail.lean >Tail.log || { tail -12 Tail.log|cut -c1-200;exit 1; }
! grep -E 'sorryAx|error:|warning:' Tail.log
cat Tail.log

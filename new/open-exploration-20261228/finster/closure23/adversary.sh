#!/bin/sh
# Additional proof-reader failure tests and two isolation controls.
set -eu
cd "$(dirname "$0")"
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
export OPENBLAS_NUM_THREADS=1
for n in check replay; do
  (cd ../hinge/width;python3 -B "$n.py") >"$w/check"
  cmp "$w/check" "../hinge/width/$n.log"
  echo "Report 51 determinant and contact control $n matched"
done
cd four
ulimit -s 32768
g++ -std=c++20 -O2 -Wall -Wextra -Werror read.cpp -o "$w/read"
python3 -B poly.py "$w/seed" >"$w/log"
python3 -B - "$w" <<'PY'
from pathlib import Path
import sys
w=Path(sys.argv[1])
ledger=Path('ledger').read_bytes()
(w/'extra').write_bytes(ledger+b'x')
(w/'invalid').write_bytes(b'\xff'+ledger[1:])
(w/'weight').write_bytes(bytes([6,0]))
(w/'wrong').write_bytes(bytes([5,1]))
A=(w/'seed').read_text().split()
assert len(A)==4200
(w/'negative').write_text(' '.join(str(int(i)-100000000000000) for i in A))
PY
for f in extra invalid weight wrong; do
  rc=0
  "$w/read" "$w/$f" <"$w/seed" >"$w/o" 2>"$w/e" || rc=$?
  test "$rc" = 3 && grep -q 'invalid certificate' "$w/e" || exit 1
  echo "rejected $f"
done
rc=0
"$w/read" ledger <"$w/negative" >"$w/o" 2>"$w/e" || rc=$?
test "$rc" = 3 && grep -q 'invalid certificate' "$w/e" || exit 1
echo "rejected negative seed"

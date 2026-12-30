"""Section 26: scaled short lists.  Wooley's count grows with the scale of the short list, so take
the short lists of known collisions, scale them by t (integer), and search partners of t*A at the
open lengths with the fixed-A lattice model and HiGHS.  Usage: b16_scaled.py t m u0,u1,..,u6 secs"""
import sys, json
from b16_sample_large import partner, check
t, m = int(sys.argv[1]), int(sys.argv[2]); u = [int(x) for x in sys.argv[3].split(",")]; secs = int(sys.argv[4])
A = [7 * t * x for x in u]
st, B = partner(A, m, secs)
ok = bool(B) and len(B) == m and check(A, B)
rec = {"t": t, "m": m, "A": A, "status": "found" if ok else st, "B": B if ok else None}
print(json.dumps(rec), flush=True)

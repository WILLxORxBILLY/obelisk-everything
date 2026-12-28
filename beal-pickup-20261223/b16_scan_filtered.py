"""Section 20 scan: short lists 7*u with largest u = K (K in KMIN..KMAX) that pass the root-of-unity
filters (b16_filters.py) at length m, searched exhaustively by the general lattice method.
Lengths are taken in the given order; once a class mod 7 has a collision, its larger open lengths
are closed by adding copies of A and are skipped.  Usage: b16_scan_filtered.py KMIN KMAX secs out m1,m2,.."""
import sys, json, itertools, math
from b16_lattice_general import solve, check
from b16_filters import passes
KMIN, KMAX, secs = map(int, sys.argv[1:4]); out = sys.argv[4]; MS = [int(t) for t in sys.argv[5].split(",")]
closed = set(); res = {"cases": []}
for m in MS:
    if m % 7 in closed: print(f"m={m}: class closed", flush=True); continue
    found = und = tested = 0
    for K in range(KMIN, KMAX + 1):
        shapes = set()
        for u in itertools.combinations_with_replacement(range(K + 1), 7):
            if u[0] != 0 or u[-1] != K or len(set(u)) < 4 or math.gcd(*u) != 1: continue
            shapes.add(min(u, tuple(sorted(K - x for x in u))))
        for u in sorted(shapes):
            A = [7 * x for x in u]
            if not passes(A, m): continue
            tested += 1
            st, B = solve(A, m, secs)
            if B:
                assert len(B) == m and check(A, B); found += 1
                res["cases"].append({"m": m, "A": A, "status": "found", "B": B})
                print(f"m={m} ({m % 7} mod 7) A={A}: FOUND", flush=True)
                break
            res["cases"].append({"m": m, "A": A, "status": st})
            if st != "INFEASIBLE": und += 1
        if found: break
    if found: closed.add(m % 7)
    print(f"m={m}: K {KMIN}..{KMAX}, {tested} short lists tested, {found} found, {und} undecided", flush=True)
    json.dump(res, open(out, "w"))

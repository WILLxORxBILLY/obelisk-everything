"""Section 26: which short lists pass the local tests at a length m?  All short lists 7u with largest
u up to KMAX (least 0, at least 4 distinct values, no common factor, one of each mirror pair) that
pass the root-of-unity filters, then the per-list local tests at 2 (mod 2^6), 3 (mod 27), 7 (mod 49).
Usage: b16_localA_scan.py m KMAX out.json"""
import sys, json, itertools, math
from b16_filters import passes
from b16_localA import local_ok
m, KMAX = int(sys.argv[1]), int(sys.argv[2]); out = sys.argv[3]
res = {"m": m, "KMAX": KMAX, "lists": []}
counts = {"total": 0, "filters": 0, "local": 0}
for K in range(3, KMAX + 1):
    shapes = set()
    for u in itertools.combinations_with_replacement(range(K + 1), 7):
        if u[0] != 0 or u[-1] != K or len(set(u)) < 4 or math.gcd(*u) != 1: continue
        shapes.add(min(u, tuple(sorted(K - x for x in u))))
    for u in sorted(shapes):
        counts["total"] += 1
        if not passes([7 * x for x in u], m): continue
        counts["filters"] += 1
        st = [local_ok(u, m, l, Kl, 10) for l, Kl in ((2, 6), (3, 3), (7, 2))]
        ok = all(s != "INFEASIBLE" for s in st)
        if ok: counts["local"] += 1
        res["lists"].append({"u": u, "status": st, "pass": ok})
    print(f"m={m} up to K={K}: {counts}", flush=True)
    json.dump(res, open(out, "w"))

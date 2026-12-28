"""Section 19 scan: every short list A = 7*u with u in [0, K] (least 0, largest K, at least 4 distinct
values, no common factor, one of each mirror pair u <-> K-u) against given lengths m, by the exhaustive
general lattice method.  Usage: b16_scan_general.py KMAX secs out.json m1,m2,..."""
import sys, json, itertools, math
from b16_lattice_general import solve, check
KMAX, secs = int(sys.argv[1]), int(sys.argv[2]); out = sys.argv[3]; MS = [int(t) for t in sys.argv[4].split(",")]
shapes = set()
for K in range(3, KMAX + 1):
    for u in itertools.combinations_with_replacement(range(K + 1), 7):
        if u[0] != 0 or u[-1] != K or len(set(u)) < 4 or math.gcd(*u) != 1: continue
        mirror = tuple(sorted(K - x for x in u))
        shapes.add(min(u, mirror))
shapes = sorted(shapes)
res = {"KMAX": KMAX, "shapes": len(shapes), "cases": []}
print(f"{len(shapes)} short lists", flush=True)
for m in MS:
    found = undecided = 0
    for u in shapes:
        A = [7 * x for x in u]
        st, B = solve(A, m, secs)
        if B:
            assert len(B) == m and check(A, B); found += 1
            res["cases"].append({"m": m, "A": A, "status": "found", "B": B})
            print(f"m={m} ({m % 7} mod 7) A={A}: FOUND", flush=True)
        else:
            res["cases"].append({"m": m, "A": A, "status": st})
            if st != "INFEASIBLE": undecided += 1
    print(f"m={m}: {found} found, {undecided} undecided of {len(shapes)}", flush=True)
    json.dump(res, open(out, "w"))

"""B16 at p = 7, symmetric collisions with the short list A fixed.  For each symmetric A = 7*{0, +-u}
with entries up to 7*Ku, and each length m (7 does not divide m) from 22 to MMAX, decide by CP-SAT
whether a symmetric B in [-V, V] (any multiplicities) has the same six means.  Within the box the
answer is exact: found (with the list) or INFEASIBLE.  Usage: b16_p7_fixedA.py Ku V MMAX secs"""
import sys, itertools, json
from fractions import Fraction as Fr
from ortools.sat.python import cp_model

def partners(A_half, a0, m, V, secs):
    M = cp_model.CpModel()
    c0 = M.NewIntVar(0, m, "c0")
    c = {v: M.NewIntVar(0, m // 2, f"c{v}") for v in range(1, V + 1)}
    M.Add(c0 + 2 * sum(c.values()) == m)
    for j in (1, 2, 3):
        M.Add(7 * sum(c[v] * v ** (2 * j) for v in c) == m * sum((7 * u) ** (2 * j) for u in A_half))
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        return "found", sorted([0] * S.Value(c0) + [s * v for v in c for _ in range(S.Value(c[v])) for s in (1, -1)])
    return S.StatusName(st), None

def check(A, B):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    Ku, V, MMAX, secs = map(int, sys.argv[1:5])
    shapes = []
    for a0 in (1, 3, 5):
        k = (7 - a0) // 2
        for half in itertools.combinations_with_replacement(range(1, Ku + 1), k):
            if len(set(half)) * 2 + 1 >= 4 and __import__("math").gcd(*half) == 1:
                shapes.append((a0, half))
    results = {}
    for a0, half in shapes:
        A = sorted([0] * a0 + [s * 7 * u for u in half for s in (1, -1)])
        row = []
        for m in range(22, MMAX + 1):
            if m % 7 == 0: continue
            st, B = partners(half, a0, m, V, secs)
            if B:
                assert check(A, B) and len(B) == m
                row.append(m); results.setdefault(str(A), {})[m] = B
            elif st != "INFEASIBLE":
                row.append(f"{m}?")
        print("A =", A, " lengths with a partner in the box (? = undecided):", row, flush=True)
    json.dump(results, open(f"b16_p7_fixedA_Ku{Ku}_V{V}.json", "w"))

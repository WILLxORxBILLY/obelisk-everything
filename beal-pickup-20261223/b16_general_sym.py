"""B16 for any prime p: symmetric collisions.  A = 7-style: A = p*{0 (a0 times), +-u ...}, B = {0 (c0
times), +-v ...}.  Both symmetric about 0, so odd moments vanish and the p-1 power means reduce to
(p-1)/2 equations in w = x^2.  Written in the binomial basis (smaller numbers, same equations since
the zeroth moments agree):  p * sum_v c_v C(v^2, j) = m * sum_u a_u C(p^2 u^2, j),  j = 1..(p-1)/2.
A needs at least (p+1)/2 distinct values (fewer are fixed by the means: Gauss quadrature).
CP-SAT picks A (u <= Ku) and B (|v| <= V) together.  Usage: b16_general_sym.py p m V Ku secs [CB]"""
import sys
from math import comb
from fractions import Fraction as Fr
from ortools.sat.python import cp_model

def parity_open(n, m, K):
    M = 2 ** K
    return any((n * Eb - m * Ea) % M == 0 and (Ea, Eb) not in ((n, m), (-n, -m))
               for Ea in range(-n, n + 1, 2) for Eb in range(-m, m + 1, 2))

def search(p, m, V, Ku, secs, CB=20, workers=4):
    k = (p - 1) // 2
    M = cp_model.CpModel()
    a0 = M.NewIntVar(1, p, "a0"); M.AddModuloEquality(1, a0, 2)
    a = {u: M.NewIntVar(0, k, f"a{u}") for u in range(1, Ku + 1)}
    M.Add(a0 + 2 * sum(a.values()) == p)
    on = {u: M.NewBoolVar(f"on{u}") for u in a}
    for u in a:
        M.Add(a[u] >= 1).OnlyEnforceIf(on[u]); M.Add(a[u] == 0).OnlyEnforceIf(on[u].Not())
    M.Add(1 + 2 * sum(on.values()) >= (p + 1) // 2)
    c0 = M.NewIntVar(0, m, "c0")
    c = {v: M.NewIntVar(0, min(m // 2, CB), f"c{v}") for v in range(1, V + 1)}
    M.Add(c0 + 2 * sum(c.values()) == m)
    nz = [v for v in c if v % p]
    bs = [M.NewBoolVar(f"nz{v}") for v in nz]
    for b, v in zip(bs, nz):
        M.Add(c[v] >= 1).OnlyEnforceIf(b); M.Add(c[v] == 0).OnlyEnforceIf(b.Not())
    M.AddBoolOr(bs)
    for j in range(1, k + 1):
        M.Add(p * sum(c[v] * comb(v * v, j) for v in c) == m * sum(a[u] * comb(p * p * u * u, j) for u in a))
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = workers
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        A = sorted([0] * S.Value(a0) + [s * p * u for u in a for _ in range(S.Value(a[u])) for s in (1, -1)])
        B = sorted([0] * S.Value(c0) + [s * v for v in c for _ in range(S.Value(c[v])) for s in (1, -1)])
        return "found", A, B
    return S.StatusName(st), None, None

def check(A, B, J):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, J + 1))

if __name__ == "__main__":
    p, m, V, Ku, secs = map(int, sys.argv[1:6]); CB = int(sys.argv[6]) if len(sys.argv) > 6 else 20
    if not parity_open(p, m, p):
        print(f"p={p} m={m}: excluded by the parity test (2a)"); sys.exit()
    st, A, B = search(p, m, V, Ku, secs, CB)
    print(f"p={p} m={m} V={V} Ku={Ku}: {st}", flush=True)
    if A:
        print("A =", A); print("B =", B)
        print("lengths", len(A), len(B), "; means 1..p-1 equal (exact):", check(A, B, p - 1),
              "; first differing mean:", next(j for j in range(p, 40) if not check(A, B, j)))

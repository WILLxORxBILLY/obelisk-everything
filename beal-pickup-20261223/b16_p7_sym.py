"""B16 at p = 7: collisions where both lists are symmetric about one centre.  Then every odd central
moment vanishes, and equal means reduce to equal mu_2, mu_4, mu_6: three equations, not six.
With A = c + 7*{0, +-u...} (A must lie in one class mod 7) and B = c + {0..., +-v...}:
    sum over pairs of B of v^(2j) * mult(v)  =  m * 7^(2j-1) * sum over pairs of A of u^(2j),  j = 1, 2, 3.
CP-SAT chooses A and B together (exact integers).  Usage: b16_p7_sym.py m V Ku seconds"""
import sys
from fractions import Fraction as Fr
from ortools.sat.python import cp_model

CB = 8
def search(m, V, Ku, secs, seed=0):
    M = cp_model.CpModel()
    a0 = M.NewIntVar(1, 5, "a0"); M.AddModuloEquality(1, a0, 2)
    a = {u: M.NewIntVar(0, 3, f"a{u}") for u in range(1, Ku + 1)}
    M.Add(a0 + 2 * sum(a.values()) == 7)
    on = {u: M.NewBoolVar(f"on{u}") for u in a}
    for u in a:
        M.Add(a[u] >= 1).OnlyEnforceIf(on[u]); M.Add(a[u] == 0).OnlyEnforceIf(on[u].Not())
    M.Add(sum(on.values()) >= 2)                       # at least 4 distinct values in A
    c0 = M.NewIntVar(0, m, "c0")
    c = {v: M.NewIntVar(0, min(m // 2, CB), f"c{v}") for v in range(1, V + 1)}
    M.Add(c0 + 2 * sum(c.values()) == m)
    M.AddBoolOr([c[v] > 0 for v in c if v % 7]) if False else None
    nz = [M.NewBoolVar(f"nz{v}") for v in c if v % 7]  # normal form: some v not divisible by 7
    for b, v in zip(nz, [v for v in c if v % 7]):
        M.Add(c[v] >= 1).OnlyEnforceIf(b); M.Add(c[v] == 0).OnlyEnforceIf(b.Not())
    M.AddBoolOr(nz)
    for j in (1, 2, 3):
        M.Add(sum(c[v] * v ** (2 * j) for v in c) == m * 7 ** (2 * j - 1) * sum(a[u] * u ** (2 * j) for u in a))
    S = cp_model.CpSolver()
    S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4; S.parameters.random_seed = seed
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        A = [0] * S.Value(a0) + [s * 7 * u for u in a for _ in range(S.Value(a[u])) for s in (1, -1)]
        B = [0] * S.Value(c0) + [s * v for v in c for _ in range(S.Value(c[v])) for s in (1, -1)]
        return S.StatusName(st), sorted(A), sorted(B)
    return S.StatusName(st), None, None

def check(A, B):
    return all(Fr(sum(x ** j for x in A), len(A)) == Fr(sum(y ** j for y in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    m, V, Ku, secs = map(int, sys.argv[1:5])
    if len(sys.argv) > 5: CB = int(sys.argv[5])
    st, A, B = search(m, V, Ku, secs)
    print(f"m={m} V={V} Ku={Ku}: {st}", flush=True)
    if A:
        print("A =", A); print("B =", B); print("len", len(A), len(B), "six means equal (exact):", check(A, B))

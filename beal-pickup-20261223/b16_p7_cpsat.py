"""B16 at p = 7, run as the Obelisk algorithm: record = the six power means, query = the length.
A collision is a list A of length 7 and a list B of length m (7 does not divide m) with the same
six means.  Integer form (scale and shift; A sits in 7Z, shown in the write-up):
    m * F(t^7) - 7 * f_B(t) = (t - 1)^7 * g(t)
F = sum of t^(a/7) over A (7 terms), f_B = sum of t^b over B (m terms), g any integer polynomial.
(t-1)^7 divides exactly the integer signed measures whose moments 0..6 vanish (Gauss's lemma).
All coefficients are small, so CP-SAT works exactly.  Usage: b16_p7_cpsat.py m K e seconds"""
import sys
from math import comb
from ortools.sat.python import cp_model

def search(m, K, e, secs, workers=4, seed=0):
    M = cp_model.CpModel()
    lo, hi = -e, 7 * K + e                           # exponent window of f_B
    F = [M.NewIntVar(0, 7, f"F{k}") for k in range(K + 1)]
    M.Add(sum(F) == 7)
    M.Add(F[0] >= 1)                                  # least entry of A at 0
    used = [M.NewBoolVar(f"u{k}") for k in range(K + 1)]
    for k in range(K + 1):
        M.Add(F[k] >= 1).OnlyEnforceIf(used[k]); M.Add(F[k] == 0).OnlyEnforceIf(used[k].Not())
    M.Add(sum(used) >= 4)                             # at most 3 distinct values is forced (Gauss)
    gl, gh = lo, hi - 7
    G = {x: M.NewIntVar(-10 * m, 10 * m, f"g{x}") for x in range(gl, gh + 1)}
    B = {x: M.NewIntVar(0, m, f"b{x}") for x in range(lo, hi + 1)}
    M.Add(sum(B.values()) == m)
    for x in range(lo, hi + 1):
        lhs = m * F[x // 7] if (x % 7 == 0 and 0 <= x // 7 <= K) else 0
        conv = sum(comb(7, i) * (-1) ** (7 - i) * G[x - i] for i in range(8) if gl <= x - i <= gh)
        M.Add(lhs - 7 * B[x] == conv)
    S = cp_model.CpSolver()
    S.parameters.max_time_in_seconds = secs
    S.parameters.num_workers = workers
    S.parameters.random_seed = seed
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        A = [7 * k for k in range(K + 1) for _ in range(S.Value(F[k]))]
        Bl = [x for x in range(lo, hi + 1) for _ in range(S.Value(B[x]))]
        return "found", A, Bl
    return S.StatusName(st), None, None

def check(A, B):
    from fractions import Fraction as Fr
    return all(Fr(sum(a ** j for a in A), len(A)) == Fr(sum(b ** j for b in B), len(B)) for j in range(1, 7))

if __name__ == "__main__":
    m, K, e, secs = map(int, sys.argv[1:5])
    st, A, B = search(m, K, e, secs)
    print(f"m={m} K={K} e={e}: {st}")
    if A:
        print("A =", A); print("B =", B); print("six means equal (exact):", check(A, B))

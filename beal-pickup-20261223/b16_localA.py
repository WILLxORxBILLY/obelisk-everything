"""Section 26: local test for a fixed short list A = 7u at length m and a prime l (2, 3 or 7).
The common mean mu = sum(u) is an integer.  B's deviations delta = b - mu satisfy
sum_B delta^j = m * mu_j(A) exactly, with m * mu_j(A) = (m/7) * sum_A (a - mu)^j, an integer here.
Unknowns: counts of delta modulo l^K (summing to m, with sum of delta = 0 modulo l^K); equations
modulo l^K for j = 1..6.  INFEASIBLE => A has no partner of length m at any scale (no l-adic
solution).  This is a necessary condition only (uniform precision).  Usage: b16_localA.py"""
from ortools.sat.python import cp_model
from fractions import Fraction as Fr

def local_ok(u, m, l, K, secs=20):
    A = [7 * x for x in u]; mu = sum(u)
    q = l ** K
    targets = []
    for j in range(1, 7):
        T = Fr(m, 7) * sum((a - mu) ** j for a in A)
        assert T.denominator == 1
        targets.append(int(T) % q)
    M = cp_model.CpModel()
    c = [M.NewIntVar(0, m, f"c{r}") for r in range(q)]
    M.Add(sum(c) == m)
    for j in range(1, 7):
        k = M.NewIntVar(-10 ** 12, 10 ** 12, f"k{j}")
        M.Add(sum(pow(r, j, q) * c[r] for r in range(q)) - targets[j - 1] == q * k)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    return S.StatusName(S.Solve(M))

if __name__ == "__main__":
    # sanity: known collisions must pass at every prime
    known = [((0, 1, 1, 2, 3, 3, 4), 39), ((0, 0, 1, 1, 2, 3, 4), 37), ((0, 1, 1, 3, 3, 5, 5), 54), ((0, 2, 2, 4, 5, 5, 6), 31),
             ((0, 1, 1, 3, 4, 5, 5), 38), ((0, 2, 2, 2, 4, 5, 6), 41)]
    for u, m in known:
        print("known", u, m, [local_ok(u, m, l, K) for l, K in ((2, 6), (3, 4), (7, 3))], flush=True)

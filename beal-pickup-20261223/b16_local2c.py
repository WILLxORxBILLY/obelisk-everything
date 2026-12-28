"""Section 21: a 2-adic test in central form (it automates the proofs for 32 and 64).
A (7 entries) and B (m entries) with equal means 1..6, lowest form for 2.  mu = S1(A)/7 is a 2-adic
integer.  d = a - mu, delta = b - mu satisfy  sum_B delta^j = m * 7^-1 * sum_A d^j  for j = 1..6.
For each parity split allowed by 2a's congruence, unknowns are counts of residues modulo 2^K:
odd delta by delta mod 2^K, even delta = 2e by e mod 2^K, odd d by d mod 2^K, even d = 2f by f mod 2^K.
Each power sum is then known modulo a power of 2 that depends on j and on which parts occur
(odd x: x^j is fixed modulo 2^(K + v2(j)) by x mod 2^K; even x = 2y: 2^j y^j modulo 2^(K + j)).
The equations are imposed modulo the least of these.  INFEASIBLE in every split => no collision."""
import sys
from ortools.sat.python import cp_model

def v2(x):
    v = 0
    while x % 2 == 0: x //= 2; v += 1
    return v

def splits(m, n=7):
    J = n - 1; out = set()
    for Ea in range(-n, n + 1, 2):
        for Eb in range(-m, m + 1, 2):
            if (n * Eb - m * Ea) % 2 ** (J + 1): continue
            if abs(Ea) == n and abs(Eb) == m and (Ea > 0) == (Eb > 0): continue   # all one parity: not lowest form
            out.add(((n - Ea) // 2, (m - Eb) // 2))                                   # (#odd in A, #odd in B)
    return sorted(out)

def test_split(m, kA, kB, K, secs, n=7):
    J = n - 1
    mu_odd = kA % 2 == 1                       # S1(A) = #odd(A) mod 2
    nod_A = (n - kA) if mu_odd else kA         # odd deviations in A
    nod_B = (m - kB) if mu_odd else kB         # odd deviations in B
    q = 2 ** K
    PB = [K + v2(j) if nod_B > 0 else K + j for j in range(1, J + 1)]
    PA = [K + v2(j) if nod_A > 0 else K - 1 + j for j in range(1, J + 1)]
    P = [min(PB[j - 1], PA[j - 1] + v2(m)) for j in range(1, J + 1)]
    M = cp_model.CpModel()
    bo = [M.NewIntVar(0, nod_B, f"bo{r}") for r in range(q)]
    be = [M.NewIntVar(0, m - nod_B, f"be{r}") for r in range(q)]
    ao = [M.NewIntVar(0, nod_A, f"ao{r}") for r in range(q)]
    ae = [M.NewIntVar(0, n - nod_A, f"ae{r}") for r in range(q)]
    for r in range(q):
        if r % 2 == 0: M.Add(bo[r] == 0); M.Add(ao[r] == 0)
    M.Add(sum(bo) == nod_B); M.Add(sum(be) == m - nod_B); M.Add(sum(ao) == nod_A); M.Add(sum(ae) == n - nod_A)
    inv7 = {}
    for j in range(1, J + 1):
        Q = 2 ** P[j - 1]
        i7 = pow(n, -1, Q)
        lhs = sum((pow(r, j, Q)) * bo[r] for r in range(q)) + sum((pow(2 * r, j, Q)) * be[r] for r in range(q))
        rhs = sum((m * i7 * pow(r, j, Q)) % Q * ao[r] for r in range(q)) + sum((m * i7 * pow(2 * r, j, Q)) % Q * ae[r] for r in range(q))
        k = M.NewIntVar(-10 ** 9, 10 ** 9, f"k{j}"); M.Add(lhs - rhs == Q * k)
    # both deviation lists sum to exactly 0
    for parts, cnt in (((bo, 1), (be, 2)), ((ao, 1), (ae, 2))),:
        pass
    Q1 = 2 ** K
    kb = M.NewIntVar(-10 ** 9, 10 ** 9, "kb"); M.Add(sum(r * bo[r] for r in range(q)) + sum(2 * r * be[r] for r in range(q)) == Q1 * kb)
    ka = M.NewIntVar(-10 ** 9, 10 ** 9, "ka"); M.Add(sum(r * ao[r] for r in range(q)) + sum(2 * r * ae[r] for r in range(q)) == Q1 * ka)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    return S.StatusName(S.Solve(M)), P

if __name__ == "__main__":
    K, secs = int(sys.argv[1]), int(sys.argv[2]); n = int(sys.argv[4]) if len(sys.argv) > 4 else 7
    for m in [int(t) for t in sys.argv[3].split(",")]:
        res = [(kA, kB, *test_split(m, kA, kB, K, secs, n)) for kA, kB in splits(m, n)]
        verdict = "FORCED (no split survives)" if res and all(r[2] == "INFEASIBLE" for r in res) else \
                  ("forced by parity alone" if not res else "not excluded")
        print(f"n={n} m={m} ({m % n} mod {n}): {verdict}; splits (odd in A, odd in B, status): {[(a, b, s) for a, b, s, _ in res]}", flush=True)

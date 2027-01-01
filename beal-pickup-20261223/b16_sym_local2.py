"""Section 45: the centred 2-adic test of section 21 (b16_local2c.test_split), strengthened for symmetric short lists.
Translate so the centre c0 of A = c0 + 7*{0, +-a1, +-a2, +-a3} is 0; then the mean is exactly 0 and deviations are values.
Added, exactly: A's residues come in pairs r, -r plus the centre 0 (the even count at residue 0 is odd); B's odd power sums
vanish (A's do), so for odd j B's congruence holds at B's own precision.  Splits (#odd in A, #odd in B) from
b16_local2c.splits (lowest form); #odd in A is even here (pairs).  INFEASIBLE for every split => no symmetric partner.
Usage: b16_sym_local2.py m K [K ...]"""
import sys
from ortools.sat.python import cp_model
from b16_local2c import splits, v2
def test_sym2(m, kA, kB, K, secs, n=7):
    J = n - 1; q = 2 ** K; nod_A, nod_B = kA, kB
    PB = [K + v2(j) if nod_B > 0 else K + j for j in range(1, J + 1)]
    PA = [K + v2(j) if nod_A > 0 else K - 1 + j for j in range(1, J + 1)]
    P = [min(PB[j - 1], PA[j - 1] + v2(m)) for j in range(1, J + 1)]
    M = cp_model.CpModel()
    bo = [M.NewIntVar(0, nod_B, f"bo{r}") for r in range(q)]; be = [M.NewIntVar(0, m - nod_B, f"be{r}") for r in range(q)]
    ao = [M.NewIntVar(0, nod_A, f"ao{r}") for r in range(q)]; ae = [M.NewIntVar(0, n - nod_A, f"ae{r}") for r in range(q)]
    for r in range(q):
        if r % 2 == 0: M.Add(bo[r] == 0); M.Add(ao[r] == 0)
        M.Add(ao[r] == ao[(q - r) % q]); M.Add(ae[r] == ae[(q - r) % q])
    h = M.NewIntVar(0, n, "half"); M.Add(ae[0] == 2 * h + 1)
    M.Add(sum(bo) == nod_B); M.Add(sum(be) == m - nod_B); M.Add(sum(ao) == nod_A); M.Add(sum(ae) == n - nod_A)
    for j in range(1, J + 1):
        Q = 2 ** (PB[j - 1] if j % 2 else P[j - 1])
        lhs = sum(pow(r, j, Q) * bo[r] for r in range(q)) + sum(pow(2 * r, j, Q) * be[r] for r in range(q))
        if j % 2: rhs = 0
        else:
            i7 = pow(n, -1, Q)
            rhs = sum((m * i7 * pow(r, j, Q)) % Q * ao[r] for r in range(q)) + sum((m * i7 * pow(2 * r, j, Q)) % Q * ae[r] for r in range(q))
        k = M.NewIntVar(-10 ** 9, 10 ** 9, f"k{j}"); M.Add(lhs - rhs == Q * k)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 2
    return S.StatusName(S.Solve(M))
if __name__ == "__main__":
    m = int(sys.argv[1]); sp = [(a, b) for a, b in splits(m) if a % 2 == 0]
    for K in map(int, sys.argv[2:]):
        res = {s: test_sym2(m, *s, K, 600) for s in sp}; alive = [s for s, st in res.items() if st != "INFEASIBLE"]
        print(f"m={m} mod 2^{K}: splits (odd in A, odd in B) {len(sp)}, infeasible {len(sp) - len(alive)}, alive {alive}", flush=True)
        if not alive: break
        sp = alive

"""B16 at p = 7: the 7-adic local test (section 19).  A collision in lowest form has A inside 7Z and
B not inside 7Z (shift A into 7Z, divide both by 7 while B stays inside 7Z; this stops because the
lists are not constant).  Then 7*S_j(B) = m*S_j(A) for j = 1..6 holds modulo 7^(L+1), and that needs
only B modulo 7^L and A modulo 7^(L+1).  The counts of B over classes mod 7^L and of A over classes
7y (y mod 7^L) satisfy linear congruences.  If none exists with some entry of B outside 7Z, no
collision of that length exists at all.  Usage: b16_local7.py L secs m1,m2,..."""
import sys
from ortools.sat.python import cp_model

def local_test(m, L, secs):
    q = 7 ** L; Q = 7 ** (L + 1)
    M = cp_model.CpModel()
    c = [M.NewIntVar(0, m, f"c{x}") for x in range(q)]
    d = [M.NewIntVar(0, 7, f"d{y}") for y in range(q)]
    M.Add(sum(c) == m); M.Add(sum(d) == 7)
    M.Add(sum(c[x] for x in range(q) if x % 7) >= 1)            # B not inside 7Z
    M.Add(d[0] >= 1)                                              # shift: one entry of A is 0
    for j in range(1, 7):
        lhs = sum(((7 * pow(x, j, q)) % Q) * c[x] for x in range(q)) - m * sum((pow(7 * y, j, Q)) * d[y] for y in range(q))
        k = M.NewIntVar(-10 ** 12, 10 ** 12, f"k{j}")
        M.Add(lhs == Q * k)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    st = S.Solve(M)
    return S.StatusName(st)

if __name__ == "__main__":
    L, secs = int(sys.argv[1]), int(sys.argv[2])
    for m in [int(t) for t in sys.argv[3].split(",")]:
        print(f"m={m} ({m % 7} mod 7) level 7^{L+1}: {local_test(m, L, secs)}", flush=True)

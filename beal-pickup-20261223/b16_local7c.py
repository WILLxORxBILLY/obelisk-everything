"""Section 23: the 7-adic test in central form.  Lowest form for 7: A = 7u inside 7Z, B not inside 7Z.
The common mean is mu = sum(u) (an integer).  d = a - mu = 7u - mu,  z = b - mu:
        sum_B z^j = m * (sum_A d^j) / 7,   j = 1..6.
A shift of both lists by 7t changes u by t and mu by 7t, so mu may be fixed modulo 7^K to one of
0..6 (seven cases).  Unknowns: counts of u modulo 7^K (7 entries) and of z modulo 7^K (m entries),
with sum of u = mu (mod 7^K).  Then sum_A d^j is known modulo 7^K, so (sum_A d^j)/7 modulo 7^(K-1),
and the equations hold modulo 7^(K-1).  B not inside 7Z: some z is not = -mu (mod 7).
INFEASIBLE in all seven cases => no collision of length m.  Usage: b16_local7c.py K secs m1,m2,.."""
import sys
from ortools.sat.python import cp_model

def case(m, K, mu, secs):
    q = 7 ** K; Q = 7 ** (K - 1)
    M = cp_model.CpModel()
    a = [M.NewIntVar(0, 7, f"a{r}") for r in range(q)]
    c = [M.NewIntVar(0, m, f"c{r}") for r in range(q)]
    M.Add(sum(a) == 7); M.Add(sum(c) == m)
    k0 = M.NewIntVar(-10 ** 9, 10 ** 9, "k0"); M.Add(sum(r * a[r] for r in range(q)) - mu == q * k0)
    kz = M.NewIntVar(-10 ** 9, 10 ** 9, "kz"); M.Add(sum(r * c[r] for r in range(q)) == q * kz)
    M.Add(sum(c[r] for r in range(q) if (r + mu) % 7) >= 1)            # some b = z + mu not in 7Z
    for j in range(1, 7):
        dsum = [((7 * r - mu) ** j) % (q * 7) for r in range(q)]        # d^j mod 7^(K+1)... use mod 7^K below
        # sum_A d^j is known mod 7^K; it is divisible by 7 (checked by the constraint), divide:
        s = M.NewIntVar(-10 ** 12, 10 ** 12, f"s{j}")
        M.Add(sum((pow(7 * r - mu, j, q)) * a[r] for r in range(q)) == 7 * s + 0 * s)  # placeholder, fixed below
    return M

def test(m, K, secs):
    q = 7 ** K; Q = 7 ** (K - 1)
    out = []
    for mu in range(7):
        M = cp_model.CpModel()
        a = [M.NewIntVar(0, 7, f"a{r}") for r in range(q)]
        c = [M.NewIntVar(0, m, f"c{r}") for r in range(q)]
        M.Add(sum(a) == 7); M.Add(sum(c) == m)
        k0 = M.NewIntVar(-10 ** 9, 10 ** 9, "k0"); M.Add(sum(r * a[r] for r in range(q)) - mu == q * k0)
        kz = M.NewIntVar(-10 ** 9, 10 ** 9, "kz"); M.Add(sum(r * c[r] for r in range(q)) == q * kz)
        M.Add(sum(c[r] for r in range(q) if (r + mu) % 7) >= 1)
        for j in range(1, 7):
            # D = sum_A d^j modulo 7^K (as an integer combination), T = D / 7 modulo 7^(K-1)
            D = sum((pow(7 * r - mu, j, q)) * a[r] for r in range(q))
            t = M.NewIntVar(-10 ** 12, 10 ** 12, f"t{j}"); w = M.NewIntVar(-10 ** 12, 10 ** 12, f"w{j}")
            M.Add(D == 7 * t + q * w)                                  # D = 7 t (mod 7^K): t = D/7 mod 7^(K-1)
            Z = sum((pow(r, j, Q)) * c[r] for r in range(q))
            v = M.NewIntVar(-10 ** 12, 10 ** 12, f"v{j}")
            M.Add(Z - m * t == Q * v)
        S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
        st = S.StatusName(S.Solve(M)); out.append(st)
        if st != "INFEASIBLE": break
    return out

if __name__ == "__main__":
    K, secs = int(sys.argv[1]), int(sys.argv[2])
    for m in [int(t) for t in sys.argv[3].split(",")]:
        res = test(m, K, secs)
        v = "FORCED (all seven cases impossible)" if len(res) == 7 and all(r == "INFEASIBLE" for r in res) else "not excluded"
        print(f"m={m} ({m % 7} mod 7) K={K}: {v}; {res}", flush=True)

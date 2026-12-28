"""Section 22: the central test at the prime 3 (the 3-adic analogue of b16_local2c.py).
A (n entries) and B (m entries) with equal means 1..n-1, integers, lowest form for 3 (not every entry of
both lists in one class mod 3; else shift and divide by 3).  mu = S1(A)/n is a 3-adic integer (3 does
not divide n).  d = a - mu, delta = b - mu:  sum_B delta^j = m * n^-1 * sum_A d^j,  j = 1..n-1.
Step 1 (splits): the law of 2e at a cube root of 1, w: (1 - w)^n divides n*f_B(w) - m*f_A(w); this
restricts the class counts of A and B mod 3.  Each allowed pair of count vectors gives the counts of
deviations in each class mod 3 (the class of mu is the class of S1(A)/n).
Step 2: unknown counts of residues of the deviations mod 3^K, by class; a deviation x not divisible by 3
fixes x^j modulo 3^(K + v3(j)); x = 3y with y mod 3^K fixes x^j modulo 3^(K + j).  Equations are
imposed modulo the least precision present.  INFEASIBLE for every split => no collision of length m."""
import sys, itertools
from ortools.sat.python import cp_model

def v3(x):
    v = 0
    while x % 3 == 0: x //= 3; v += 1
    return v

def divisible_w(P, Q, e):
    """is P + Q w divisible by (1 - w)^e in Z[w], w^2 = -1 - w"""
    for _ in range(e):
        P2, Q2 = 2 * P - Q, P + Q          # (P + Q w)(2 + w); 1/(1 - w) = (2 + w)/3
        if P2 % 3 or Q2 % 3: return False
        P, Q = P2 // 3, Q2 // 3
    return True

def splits(m, n):
    out = []
    for a in itertools.product(range(n + 1), repeat=2):
        a = (a[0], a[1], n - a[0] - a[1])
        if a[2] < 0: continue
        for b0 in range(m + 1):
            for b1 in range(m + 1 - b0):
                b = (b0, b1, m - b0 - b1)
                if any(a[c] == n and b[c] == m for c in range(3)): continue        # one class: not lowest form
                P = n * (b[0] - b[2]) - m * (a[0] - a[2]); Q = n * (b[1] - b[2]) - m * (a[1] - a[2])
                if divisible_w(P, Q, n): out.append((a, b))
    return out

def test_split(m, n, a, b, K, secs):
    J = n - 1; q = 3 ** K
    mu = (pow(n, -1, 3) * (a[1] + 2 * a[2])) % 3                     # class of the mean
    dA = [a[(r + mu) % 3] for r in range(3)]; dB = [b[(r + mu) % 3] for r in range(3)]   # deviations by class
    def prec(cnt, j):
        nz = cnt[1] + cnt[2] > 0
        return K + v3(j) if nz else K + j
    P = [min(prec(dB, j), prec(dA, j) - 1 + v3(m)) for j in range(1, J + 1)]
    M = cp_model.CpModel()
    def part(cnt, name):
        nzv = {r: M.NewIntVar(0, max(cnt[r % 3], 0), f"{name}n{r}") for r in range(q) if r % 3}
        zv = {r: M.NewIntVar(0, cnt[0], f"{name}z{r}") for r in range(q)}
        for c in (1, 2): M.Add(sum(v for r, v in nzv.items() if r % 3 == c) == cnt[c])
        M.Add(sum(zv.values()) == cnt[0])
        return nzv, zv
    Bn, Bz = part(dB, "B"); An, Az = part(dA, "A")
    for j in range(1, J + 1):
        Qm = 3 ** P[j - 1]; inv = pow(n, -1, Qm)
        lhs = sum(pow(r, j, Qm) * v for r, v in Bn.items()) + sum(pow(3 * r, j, Qm) * v for r, v in Bz.items())
        rhs = sum((m * inv * pow(r, j, Qm)) % Qm * v for r, v in An.items()) + sum((m * inv * pow(3 * r, j, Qm)) % Qm * v for r, v in Az.items())
        k = M.NewIntVar(-10 ** 12, 10 ** 12, f"k{j}"); M.Add(lhs - rhs == Qm * k)
    for (Pn, Pz), nm in (((Bn, Bz), "b"), ((An, Az), "a")):
        k = M.NewIntVar(-10 ** 12, 10 ** 12, f"s{nm}")
        M.Add(sum(r * v for r, v in Pn.items()) + sum(3 * r * v for r, v in Pz.items()) == q * k)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 4
    return S.StatusName(S.Solve(M))

if __name__ == "__main__":
    K, secs = int(sys.argv[1]), int(sys.argv[2]); n = int(sys.argv[4]) if len(sys.argv) > 4 else 7
    for m in [int(t) for t in sys.argv[3].split(",")]:
        sp = splits(m, n); res = []
        for a, b in sp:
            st = test_split(m, n, a, b, K, secs); res.append(st)
            if st != "INFEASIBLE": break
        verdict = ("forced by the cube-root congruence alone" if not sp else
                   "FORCED (no split survives)" if all(r == "INFEASIBLE" for r in res) else "not excluded")
        print(f"n={n} m={m} ({m % n} mod {n}): {verdict}; {len(sp)} splits, {len(res)} tested", flush=True)

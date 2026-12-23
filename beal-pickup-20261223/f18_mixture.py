"""B05 pick-up: which mixtures of stopping counts t <= T reach the exact optimum?

Lower bound (record, and one line): a law P on {0..m} has dTV(P, pi) >= pi(J > m), with
equality exactly when P_j >= pi_j for every j <= m ("domination").
The Beal session certified equality for m = 5 and 7..40 by MATCHING the conditional law
pi(. | J <= m), and left m = 2, 3, 4, 6 as "tested selection gave no positive weights".
Here both questions are decided exactly by linear programming in rational arithmetic:
  MATCH:     sum_t w_t P_t = pi(. | J <= m),          w >= 0
  DOMINATE:  sum_t w_t P_t(j) >= pi_j  (j <= m),      w >= 0, sum w = 1
Infeasibility is certified by a Farkas vector that is rechecked independently.
"""
from fractions import Fraction as Fr
import sys, time
from f18_process import laws_int, pi_bounds

def simplex(A, b, cost=None):
    """exact two-phase simplex, Bland's rule.  min cost.x  s.t.  A x = b, x >= 0.
    returns ('infeasible', y) with Farkas y, or ('optimal', x, value)."""
    m, n = len(A), len(A[0])
    A = [row[:] for row in A]; b = b[:]
    sign = [1] * m
    for i in range(m):
        if b[i] < 0:
            A[i] = [-x for x in A[i]]; b[i] = -b[i]; sign[i] = -1
    T = [A[i] + [Fr(int(i == k)) for k in range(m)] + [b[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    def run(z, allowed):
        while True:
            e = next((j for j in allowed if z[j] < 0), None)
            if e is None:
                return
            best = None
            for i in range(m):
                if T[i][e] > 0:
                    r = T[i][-1] / T[i][e]
                    if best is None or r < best[0] or (r == best[0] and basis[i] < basis[best[1]]):
                        best = (r, i)
            if best is None:
                raise ArithmeticError("unbounded")
            i = best[1]; piv = T[i][e]
            T[i] = [x / piv for x in T[i]]
            for k in range(m):
                if k != i and T[k][e]:
                    f = T[k][e]; Ti = T[i]
                    T[k] = [x - f * y for x, y in zip(T[k], Ti)]
            f = z[e]
            if f:
                Ti = T[i]
                for j in range(len(z)):
                    z[j] -= f * Ti[j]
            basis[i] = e
    z = [-sum(T[i][j] for i in range(m)) for j in range(n)] + [Fr(0)] * m + [-sum(T[i][-1] for i in range(m))]
    run(z, range(n))
    if -z[-1] > 0:
        y = [(1 - z[n + i]) * sign[i] for i in range(m)]      # Farkas vector for the original rows
        return ('infeasible', y)
    if cost is None:
        x = [Fr(0)] * n
        for i, bi in enumerate(basis):
            if bi < n: x[bi] = T[i][-1]
        return ('optimal', x, None)
    # drive artificials out of the basis
    for i in range(m):
        if basis[i] >= n:
            e = next((j for j in range(n) if T[i][j] != 0), None)
            if e is not None:
                piv = T[i][e]; T[i] = [x / piv for x in T[i]]
                for k in range(m):
                    if k != i and T[k][e]:
                        f = T[k][e]; T[k] = [x - f * y for x, y in zip(T[k], T[i])]
                basis[i] = e
    z = list(cost) + [Fr(0)] * m + [Fr(0)]
    for i, bi in enumerate(basis):
        if bi < n and z[bi]:
            f = z[bi]
            for j in range(len(z)): z[j] -= f * T[i][j]
    run(z, range(n))
    x = [Fr(0)] * n
    for i, bi in enumerate(basis):
        if bi < n: x[bi] = T[i][-1]
    return ('optimal', x, -z[-1])

def laws_fr(m, T):
    L = laws_int(m, T)
    return [[Fr(v, 1 << ((m + 1) * t)) for v in L[t]] for t in range(T + 1)]

def match(m, T, L=None):
    L = L or laws_fr(m, T)
    c, d = [], 1
    for j in range(m + 1):
        if j: d *= 2**j - 1
        c.append(Fr(1, d))
    tot = sum(c); c = [x / tot for x in c]
    A = [[L[t][j] for t in range(T + 1)] for j in range(m + 1)]
    r = simplex(A, c)
    if r[0] == 'infeasible':
        y = r[1]
        assert all(sum(y[j] * L[t][j] for j in range(m + 1)) <= 0 for t in range(T + 1))
        assert sum(y[j] * c[j] for j in range(m + 1)) > 0
        return None
    w = r[1]
    assert all(x >= 0 for x in w) and all(sum(w[t] * L[t][j] for t in range(T + 1)) == c[j] for j in range(m + 1))
    return w

def dominate(m, T, lo, hi, L=None):
    """True/False with certificate, for the true (irrational) pi."""
    L = L or laws_fr(m, T)
    nT = T + 1
    def system(pv):
        A = [[L[t][j] for t in range(nT)] + [Fr(-int(k == j)) for k in range(m + 1)] for j in range(m + 1)]
        A.append([Fr(1)] * nT + [Fr(0)] * (m + 1))
        return A, list(pv[:m+1]) + [Fr(1)]
    A, b = system(hi)                      # harder system: feasible here => feasible for pi
    r = simplex(A, b)
    if r[0] == 'optimal':
        w = r[1][:nT]
        assert all(x >= 0 for x in w) and sum(w) == 1
        assert all(sum(w[t] * L[t][j] for t in range(nT)) >= hi[j] for j in range(m + 1))
        return True, w
    A, b = system(lo)                      # easier system: infeasible here => infeasible for pi
    r = simplex(A, b)
    if r[0] == 'infeasible':
        y = r[1]
        assert all(sum(y[j] * L[t][j] for j in range(m + 1)) + y[m + 1] <= 0 for t in range(nT))
        assert all(-y[j] <= 0 for j in range(m + 1))
        # y.b > 0 for the true pi: use the bracket end that is worse for us
        assert sum(y[j] * (lo[j] if y[j] > 0 else hi[j]) for j in range(m + 1)) + y[m + 1] > 0
        return False, y
    return None, None                      # undecided inside the bracket (does not happen below)

def excess(m, T, mid, L=None):
    """min over mixtures of dTV - tail, exact for the bracket midpoint."""
    L = L or laws_fr(m, T); nT = T + 1
    A = [[L[t][j] for t in range(nT)] + [Fr(int(k == j)) for k in range(m + 1)] + [Fr(-int(k == j)) for k in range(m + 1)]
         for j in range(m + 1)]
    A.append([Fr(1)] * nT + [Fr(0)] * (2 * m + 2))
    cost = [Fr(0)] * nT + [Fr(1)] * (m + 1) + [Fr(0)] * (m + 1)
    r = simplex(A, list(mid[:m+1]) + [Fr(1)], cost)
    return r[2], r[1][:nT]

if __name__ == "__main__":
    M1 = int(sys.argv[1]) if len(sys.argv) > 1 else 12
    M2 = int(sys.argv[2]) if len(sys.argv) > 2 else 12
    lo, hi = pi_bounds(80); mid = [(a + b) / 2 for a, b in zip(lo, hi)]
    print("m | MATCH with t<=2m | DOMINATE with t<=2m | least T that dominates | notes", flush=True)
    for m in range(1, M1 + 1):
        t0 = time.time()
        L = laws_fr(m, 2 * m)
        w = match(m, 2 * m, L)
        ok, cert = dominate(m, 2 * m, lo, hi, L)
        note = ""
        if w is not None:
            note = "match support t=" + ",".join(str(t) for t, x in enumerate(w) if x)
        if ok:
            note += " | dom support t=" + ",".join(str(t) for t, x in enumerate(cert) if x)
        leastT = None
        if ok:
            leastT = 2 * m
            for T in range(2 * m - 1, -1, -1):          # feasibility is monotone in T
                if dominate(m, T, lo, hi)[0]: leastT = T
                else: break
        else:
            for T in range(2 * m + 1, 6 * m + 8):
                if dominate(m, T, lo, hi)[0]:
                    leastT = T; break
            ex, wx = excess(m, 2 * m, mid, L)
            tail = 1 - sum(mid[:m+1])
            note += f" | best dTV with t<=2m exceeds the tail by factor {float(1 + ex / tail):.6f}"
        print(f"{m} | {'yes' if w is not None else 'NO'} | {'yes' if ok else 'NO'} | {leastT} | {note} "
              f"[{time.time() - t0:.1f}s]", flush=True)
    for m in range(M1 + 1, M2 + 1):
        t0 = time.time()
        w = match(m, 2 * m)
        sup = [t for t, x in enumerate(w) if x] if w is not None else None
        print(f"{m} | {'yes' if w is not None else 'NO'} | (implied yes) | - | match support size "
              f"{len(sup) if sup else 0}: offsets 2m-t = {[2*m - t for t in reversed(sup)] if sup else None} "
              f"[{time.time() - t0:.1f}s]", flush=True)

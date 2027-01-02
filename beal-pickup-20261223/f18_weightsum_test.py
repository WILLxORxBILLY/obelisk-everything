"""Section 53, failed route 1: the weight sum W_S(1) of the m-term combination that matches mu on the m small
nodes.  det[mu | x^S] = det V_S * (1 - W_S(1)), so the conjecture says W_S(1) != 1.  Test: is |W_S(1)| < 1 always?
Answer: no (it reaches 10^13), so no inequality proof this way.  Usage: f18_weightsum_test.py MMAX"""
# W_S(1) = 1 - det M / det V_S : the weight sum of the m-term combination matching mu on the m small nodes.
import itertools, sys
from fractions import Fraction as Fr
def solve(Mx, b):
    n = len(Mx); A = [row[:] + [b[i]] for i, row in enumerate(Mx)]
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c] != 0), None)
        if p is None: return None
        A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return [A[i][n] / A[i][i] for i in range(n)]
def run(m):
    L = [Fr(1, 2**s) - Fr(2**s - 1, 2**(m + 1)) for s in range(m + 1)]
    def A(xv):
        tot = Fr(0)
        for i in range(m + 1):
            pr = Fr(1)
            for s in range(i): pr *= (xv - L[m - s])
            tot += 2**(i * (i + 3) // 2) * pr
        return tot
    A1 = A(Fr(1)); mu = [A(l) / A1 for l in L]
    worst = (Fr(-10**9), None); lo = (Fr(10**9), None); n = 0; big = 0
    for S in itertools.combinations(range(2 * m + 1), m):
        V = [[L[s]**t for t in S] for s in range(1, m + 1)]
        c = solve(V, mu[1:])
        w = sum(c); n += 1
        if w > worst[0]: worst = (w, S)
        if w < lo[0]: lo = (w, S)
        if abs(w) >= 1: big += 1
    return n, worst, lo, big
for m in range(2, int(sys.argv[1]) + 1):
    n, hi, lo, big = run(m)
    print(f"m={m}: {n} sets; max W_S(1) = {float(hi[0]):.6g} at {hi[1]}; min = {float(lo[0]):.6g} at {lo[1]}; sets with |W_S(1)| >= 1: {big}", flush=True)

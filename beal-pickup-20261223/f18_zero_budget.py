"""Section 51: the zero-budget lemma.  For every m, the nodes satisfy 1 = L_0 > |L_1| > |L_m| > |L_2| > |L_{m-1}| > ... with
signs +, +, -, +, -, ..., so any non-zero s_t = sum_k beta_k L_k^t has at most m + 1 integer zeros (Laguerre's rule on even and
odd t separately).  Checks: (1) the interleaving, exactly, for m = 1..300; (2) for random m-sets S (m = 3..8), the sequence
that vanishes on S has no zero outside S in t = -60..120, or at most one."""
import random, itertools
from fractions import Fraction as Fr
def nodes(m):
    n = m + 1
    return [Fr(1, 2 ** s) - Fr(2 ** s - 1, 2 ** n) for s in range(m + 1)]
def order(m):
    n = m + 1; o = [0]
    for d in range(1, (n + 1) // 2 + 1):
        if d < n - d: o += [d, n - d]
        elif d == n - d: o += [d]
    return [k for k in o if k <= m]
ok1 = True
for m in range(1, 301):
    L = nodes(m); o = order(m)
    assert sorted(o) == list(range(m + 1)), m
    mags = [abs(L[k]) for k in o]; signs = [1 if L[k] > 0 else -1 for k in o]
    ok1 &= all(mags[i] > mags[i + 1] for i in range(m)) and signs[:2] == [1, 1][:len(signs[:2])] and all(signs[i] != signs[i + 1] for i in range(1, m))
print("interleaving 1 = L_0 > |L_1| > |L_m| > |L_2| > ... with signs +, +, -, +, -, ... for m = 1..300:", ok1)
def solve_null(rows):
    # one non-zero vector in the null space of an m x (m+1) rational matrix (Gaussian elimination)
    M = [r[:] for r in rows]; n = len(M[0]); piv = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]; M[r] = [x / M[r][c] for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0: M[i] = [a - M[i][c] * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
    free = next(c for c in range(n) if c not in piv)
    v = [Fr(0)] * n; v[free] = Fr(1)
    for i, c in enumerate(piv): v[c] = -M[i][free]
    return v
random.seed(1); worst = 0; trials = 0
for m in range(3, 9):
    L = nodes(m)
    for _ in range(40):
        S = sorted(random.sample(range(2 * m + 1), m))
        beta = solve_null([[l ** t for l in L] for t in S])
        extra = [t for t in range(-60, 121) if t not in S and sum(b * l ** t for b, l in zip(beta, L)) == 0]
        worst = max(worst, len(extra)); trials += 1
print(f"random m-sets (m = 3..8, {trials} trials): most integer zeros outside S in t = -60..120: {worst} (the lemma allows 1)")

"""Section 53: exact checks of the identities used there (rationals, m = 2..MMAX).
 (a) det[mu | x^S] = det V_S * (1 - W_S(1)), V_S = columns on the m small nodes, W_S the m-term combination matching
     mu there (random sets S).
 (b) the small nodes are symmetric about c = 2^-(m+1): L_s - c = -(L_{m+1-s} - c), s = 1..m.
 (c) x^k V_k = N * (tail of the power series A/N from degree k), for k = 0..m.
 (d) observed patterns: v2(mu_s) = -s(m+1-s) - [m odd]; sign of the x^j coefficient of A is (-1)^C(m-j+1, 2).
Usage: f18_identities_check.py MMAX"""
import sys, random, math
from fractions import Fraction as Fr
random.seed(53)
def v2(x):
    x = Fr(x); n, d = abs(x.numerator), x.denominator; v = 0
    while n % 2 == 0: n //= 2; v += 1
    while d % 2 == 0: d //= 2; v -= 1
    return v
def det(M):
    M = [[Fr(x) for x in r] for r in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return Fr(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            if f: M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return d
def pmul(a, b):
    out = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return out
def solve(Mx, b):
    n = len(Mx); A = [row[:] + [b[i]] for i, row in enumerate(Mx)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return [A[i][n] / A[i][i] for i in range(n)]
def check(m):
    L = [Fr(1, 2**s) - Fr(2**s - 1, 2**(m + 1)) for s in range(m + 1)]
    Apoly = [Fr(0)]
    for i in range(m + 1):
        pr = [Fr(1)]
        for s in range(i): pr = pmul(pr, [-L[m - s], Fr(1)])
        pr = [2**(i * (i + 3) // 2) * x for x in pr]
        Apoly = [(Apoly[j] if j < len(Apoly) else 0) + (pr[j] if j < len(pr) else 0) for j in range(max(len(Apoly), len(pr)))]
    ev = lambda P, xv: sum(c * xv**j for j, c in enumerate(P))
    A1 = ev(Apoly, Fr(1)); mu = [ev(Apoly, l) / A1 for l in L]
    N = [Fr(1)]
    for l in L: N = pmul(N, [-l, Fr(1)])
    ok = {}
    # (a)
    good = True
    for _ in range(20):
        S = sorted(random.sample(range(2 * m + 1), m))
        M = [[mu[s]] + [L[s]**t for t in S] for s in range(m + 1)]
        V = [[L[s]**t for t in S] for s in range(1, m + 1)]
        w = sum(solve(V, mu[1:]))
        good &= det(M) == det(V) * (1 - w)
    ok['a'] = good
    # (b)
    c = Fr(1, 2**(m + 1)); ok['b'] = all(L[s] - c == -(L[m + 1 - s] - c) for s in range(1, m + 1))
    # (c): power series r = A/N to degree 3m+2, tail from k, times N, divided by x^k, must equal V_k (degree <= m) and
    #      satisfy x^k V_k == A mod N (checked at the nodes)
    K = 3 * m + 3; r = [Fr(0)] * K
    for n in range(K):
        acc = Apoly[n] if n < len(Apoly) else Fr(0)
        for i in range(1, min(n, m + 1) + 1): acc -= N[i] * r[n - i]
        r[n] = acc / N[0]
    good = True
    for k in range(m + 1):
        tail = [Fr(0)] * k + r[k:2 * m + 2]
        prod = pmul(N, tail)[:2 * m + 2]
        Vk = prod[k:k + m + 1]
        good &= all(x == 0 for x in prod[:k]) and all(x == 0 for x in prod[k + m + 1:2 * m + 2])
        good &= all(ev(Vk, l) * l**k == ev(Apoly, l) for l in L)
    ok['c'] = good
    # (d)
    ok['d: v2(mu_s)'] = all(v2(mu[s]) == -s * (m + 1 - s) - (m % 2) for s in range(1, m + 1))
    ok['d: signs of A'] = all((Apoly[j] > 0) == ((-1)**math.comb(m - j + 1, 2) > 0) and Apoly[j] != 0 for j in range(m + 1))
    return ok
if __name__ == "__main__":
    for m in range(2, int(sys.argv[1]) + 1):
        print(f"m={m}: {check(m)}", flush=True)

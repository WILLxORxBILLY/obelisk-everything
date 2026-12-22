# tracker #173. Agent-written (alpha-trion for session e13cf057, 2026-11-12).
# Exact small cases and float checks for the lattice round trip round the axis
# (records/runs/20261112-round-the-axis/RESULTS.md). Convention as in
# records/runs/20261112-cone-switch/numerics/axis.py: place cell (i, j) weighs tri(i,j)*mid_i/n^2,
# surface cell k has area s_k = mid_k/n, round trip M = S^{-1} G.
from fractions import Fraction as F
import math

def tri(i, j):
    return 1 if j < i else (F(1, 2) if j == i else 0)

def G(n, p):
    mid = [F(2*k+1, 2*n) for k in range(n)]
    g = [[F(0)]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            t = tri(i, j)
            if t == 0: continue
            K = {}
            K[i] = K.get(i, 0) + p
            K[j] = K.get(j, 0) + (1 - p)
            for k, a in K.items():
                for l, b in K.items():
                    g[k][l] += t*mid[i]*a*b/n**2
    return g, mid

def closed(n, p, k, l):
    # n^3 G_kl = [k=l] E_k + c q_max ; M_kl = n^3 G_kl / (n q_k)
    q = lambda m: F(2*m+1, 2)
    c = p*(1-p)
    E = p**2*q(k)**2 + (1-p)**2*(n**2 - q(k)**2 - F(1, 4))/2
    num = (E if k == l else 0) + c*q(max(k, l))
    return num/n**3

ok = True
for n in range(1, 6):
    for p in [F(0), F(1, 3), F(1, 2), F(9, 10), F(1)]:
        g, mid = G(n, p)
        for k in range(n):
            for l in range(n):
                if g[k][l] != closed(n, p, k, l):
                    ok = False; print("MISMATCH", n, p, k, l, g[k][l], closed(n, p, k, l))
        # cell-0 quotient M_00 = (1-p)^2 n + (4p - 2p^2 - 1)/(2n)
        M00 = g[0][0]/(mid[0]/n)
        if M00 != (1-p)**2*n + (4*p - 2*p**2 - 1)/(2*n):
            ok = False; print("M00 mismatch", n, p, M00)
        # column-0 sum of volume weights: sum_i tri(i,0) mid_i = (n^2 - 1/2)/(2n)
        col0 = sum(tri(i, 0)*mid[i] for i in range(n))
        if col0 != (n*n - F(1, 2))/(2*n):
            ok = False; print("col0 mismatch", n, col0)
print("closed form, cell-0 quotient, column sum on n=1..5, p in {0,1/3,1/2,9/10,1}:", "all exact" if ok else "FAILED")

def top(n, p, iters=4000):
    g, mid = G(n, p)
    s = [float(m)/n for m in mid]
    B = [[float(g[k][l])/math.sqrt(s[k]*s[l]) for l in range(n)] for k in range(n)]
    shift = 2.0  # power iteration on B + shift*I (B is non-negative, so this is safe)
    x = [1.0]*n
    for _ in range(iters):
        y = [sum(B[k][l]*x[l] for l in range(n)) + shift*x[k] for k in range(n)]
        m = math.sqrt(sum(v*v for v in y)); x = [v/m for v in y]
    y = [sum(B[k][l]*x[l] for l in range(n)) for k in range(n)]
    lam = sum(a*b for a, b in zip(x, y))/sum(a*a for a in x)
    return lam, x

def Hq(n):  # sum_{l<n} 1/(l+1/2)
    return sum(1/(l+0.5) for l in range(n))

print("\nn   p    lower M00     top       upper U_n    share on cell nearest A   eps_n bound")
for p in [0.5, 0.9, 1.0]:
    for n in [10, 20, 40, 80, 160]:
        lam, x = top(n, F(p).limit_denominator(100))
        c = p*(1-p)
        lo = (1-p)**2*n + (4*p - 2*p*p - 1)/(2*n)
        up = (1-p)**2*n + p*p + c*Hq(n)
        share = x[0]**2/sum(v*v for v in x)
        gap = (1-p)**2*(2*n/3 - 1/(2*n)) - p*p
        eps = c*Hq(n)/gap if gap > 0 else float('nan')
        print(f"{n:4d} {p:.1f} {lo:11.4f} {lam:9.4f} {up:11.4f} {share:14.6f} {eps:16.6f}")

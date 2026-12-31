"""Section 35: a proof that the best single stopping count is 2m for every m >= 9 (open item 6).
Chain (section 5): J on {0..m}, start m; down 1-2^-j, stay (2^-j+2^-m)/2, up (2^-j-2^-m)/2.
pi_j = C / prod_{i<=j}(2^i - 1), C = 1/prod_{r>=1}(1+2^-r).  dTV_t = dTV(law of J_t, pi).
Checks:
 1. Theorem 1 (exact solution): law of J_t = sum_k c_k L_k^t R_k, R_k(x) = prod_{i<k}(x-2^i) prod_{i=1}^{m-k}(x+2^i),
    L_k = 2^-k - (2^k-1)/2^(m+1), c_k = [m,k]_2 (2^(m+1-k)+2^k)/(2^(m+1-k)+1) / D(m,k),
    D(m,k) = prod_{i<k}(1+2^i) prod_{i=1}^{m-k}(1+2^i).  Exact, m = 1..22, t = 0..3m+4.
 2. The weight recursion identity (polynomial identity in X = 2^k, Y = 2^(m-k)).
 3. The limit function F(s) = lim 2^m dTV_{2m+s}, both signs e' = (-1)^(m+s).
 4. The explicit error bound Delta_m(s) and the four inequalities, for m = 11..200, 300, 500, 1000
    (beyond, every error term is 2^-m times a polynomial in m, or at most 0.455 2^(2|s|-m) <= 0.057 2^|s|).
 5. The error bound against the true values, m = 12..40.
"""
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
getcontext().prec = 80

def qbin(n, k):
    if k < 0 or k > n: return 0
    num = den = 1
    for i in range(k): num *= 2**(n - i) - 1; den *= 2**(i + 1) - 1
    return num // den

def polymul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i + j] += x * y
    return out

def Rk(k, m):
    p = [1]
    for i in range(k): p = polymul(p, [-2**i, 1])
    for i in range(1, m - k + 1): p = polymul(p, [2**i, 1])
    return p

def Dmk(m, k):
    d = 1
    for i in range(k): d *= 1 + 2**i
    for i in range(1, m - k + 1): d *= 1 + 2**i
    return d

def ck(m, k): return Fr(qbin(m, k) * (2**(m + 1 - k) + 2**k), (2**(m + 1 - k) + 1) * Dmk(m, k))
def Lk(m, k): return Fr(1, 2**k) - Fr(2**k - 1, 2**(m + 1))

def chain_laws(m, T):
    P = [Fr(0)] * m + [Fr(1)]; out = [P]
    for _ in range(T):
        Q = [Fr(0)] * (m + 1)
        for j, x in enumerate(P):
            if not x: continue
            dn = 1 - Fr(1, 2**j); st = (Fr(1, 2**j) + Fr(1, 2**m)) / 2; up = (Fr(1, 2**j) - Fr(1, 2**m)) / 2
            if j > 0: Q[j - 1] += x * dn
            Q[j] += x * st
            if j < m: Q[j + 1] += x * up
        P = Q; out.append(P)
    return out

# ---- 1. exact solution
ok = True
for m in range(1, 23):
    c = [ck(m, k) for k in range(m + 1)]
    ok &= sum(c) == 1 and all(x > 0 for x in c)
    R = [Rk(k, m) for k in range(m + 1)]
    ok &= all(sum(c[k] * R[k][j] for k in range(m + 1)) == (1 if j == m else 0) for j in range(m + 1))  # x^m
    L = chain_laws(m, 3 * m + 4)
    for t in range(3 * m + 5):
        ok &= all(sum(c[k] * Lk(m, k)**t * R[k][j] for k in range(m + 1)) == L[t][j] for j in range(m + 1))
print("1. exact solution (weights positive, sum 1, expand x^m; equals the chain law), m = 1..22, t = 0..3m+4:", ok)

# ---- 2. the weight recursion identity, as a polynomial identity (checked on a grid of X, Y, degree <= 3 each way)
def lhs(X, Y): return (X * Y - 1) * (2 * Y + X)
def rhs(X, Y): return X * (Y - 1) * (2 * Y + 1) + Y * (X + 2) * (X - 1)
print("2. (XY-1)(2Y+X) = X(Y-1)(2Y+1) + Y(X+2)(X-1) on a 9 x 9 grid (both sides of degree 3):",
      all(lhs(X, Y) == rhs(X, Y) for X in range(-4, 5) for Y in range(-4, 5)))

# ---- 3. the limit function
NJ = 60
Cinv = Dm(1)
for r in range(1, 400): Cinv *= 1 + Dm(2) ** -r
C = 1 / Cinv
p = [Dm(1)]
for j in range(1, NJ): p.append(p[-1] / (2**j - 1))
pi = [C * x for x in p]
def alpha_inf(s, e):
    a = 1 - Dm(2) ** (-s - 1); b = e * Dm(2) ** (-s) / 6
    out = []
    for j in range(NJ):
        u = pi[j] - (pi[j - 1] if j else 0)
        w = (-1) ** j * (pi[j] + (pi[j - 1] if j else 0))
        out.append(a * u + b * w)
    return out
F = lambda s, e: sum(max(x, 0) for x in alpha_inf(s, e))
print("3. C =", round(float(C), 12), " 2C/3 =", round(float(2 * C / 3), 12))
print("   F(0) for e' = +1, -1:", round(float(F(0, 1)), 12), round(float(F(0, -1)), 12),
      " F(-1):", round(float(F(-1, 1)), 12), round(float(F(-1, -1)), 12))
others = min(min(F(s, 1), F(s, -1)) for s in list(range(-30, 0)) + list(range(1, 60)) if s != 0)
print("   least F(s) over s != 0 in [-30, 59]:", round(float(others), 12), " gap to F(0):", round(float(others - F(0, 1)), 6))

# ---- 4. the explicit error bound and the four inequalities (Decimal: no overflow)
Cf = C; F0 = 2 * C / 3; two = Dm(2)
def Delta(m, s):
    eps = two ** -m; t = 2 * m + s; S = two ** -s
    d = (eps / 2) * Dm("6.5") + (S / 2) * min((t + 1) * eps, two) + (S / 6) * min(3 * t * eps, two) \
        + Dm("0.455") * eps * S * S
    d += 4 * eps * (abs(1 - S / 2) + S / 6)
    return d
def Flow(s):
    if s == -1: return Dm(1) / 3
    if s >= 1: return Cf * (1 - two ** -s / 3)
    return Cf * two ** (-s) / 3
u0 = 3
worst = {}
for m in list(range(11, 201)) + [300, 500, 1000]:
    up = F0 + Delta(m, 0)
    g1 = min(Flow(s) - Delta(m, s) for s in range(1, 4 * m + 200))
    g2 = Flow(-1) - Delta(m, -1)
    g3 = min(Flow(s) - Delta(m, s) for s in range(-(m - u0), -1))
    s1 = u0 - m
    g4 = Flow(s1) - Delta(m, s1) - 2
    worst[m] = min(g1, g2, g3, g4) - up
    if worst[m] <= 0: print("   fails at m =", m); break
print("4. margin (least lower bound over t != 2m, minus the upper bound at t = 2m), units of 2^-m:",
      {m: round(float(worst[m]), 6) for m in (11, 12, 13, 16, 20, 30, 100, 200, 1000) if m in worst})
# ---- 5. bound against the truth (80-digit decimals: the true distance is near 2^-m)
mx = Dm(0); okb = True
for m in range(12, 41):
    c = [ck(m, k) for k in range(m + 1)]; R = [Rk(k, m) for k in range(m + 1)]
    tail = 1 - sum(pi[:m + 1])
    for s in range(-(m - u0), 12):
        t = 2 * m + s
        P = [sum(c[k] * Lk(m, k)**t * R[k][j] for k in range(m + 1)) for j in range(m + 1)]
        d = sum(max(pi[j] - Dm(P[j].numerator) / Dm(P[j].denominator), Dm(0)) for j in range(m + 1)) + tail
        e = 1 if (m + s) % 2 == 0 else -1
        err = abs(d * two**m - F(s, e))
        okb &= err <= Delta(m, s); mx = max(mx, err / Delta(m, s))
print("5. |2^m dTV - F(s)| <= Delta_m(s) for m = 12..40, s = -(m-3)..11:", okb, " largest ratio:", round(float(mx), 4))
# ---- 6. small m: exact distances for t <= 6m+40; every later t is excluded by
#      dTV(P_t, pi) >= dTV(stat_m, pi) - (1/2) sum_{k>=1} c_k |L_k|^t ||R_k||_1 (decreasing in t)
res = {}; okt = True
for m in range(1, 11):
    c = [ck(m, k) for k in range(m + 1)]; R = [Rk(k, m) for k in range(m + 1)]
    tail = 1 - sum(pi[:m + 1]); T = 6 * m + 40
    def dist(P):
        return sum(max(pi[j] - Dm(P[j].numerator) / Dm(P[j].denominator), Dm(0)) for j in range(m + 1)) + tail
    ds = [dist([sum(c[k] * Lk(m, k)**t * R[k][j] for k in range(m + 1)) for j in range(m + 1)]) for t in range(T + 1)]
    best = min(range(T + 1), key=lambda t: ds[t])
    second = min(d for t, d in enumerate(ds) if t != best)
    dstat = dist([c[0] * R[0][j] for j in range(m + 1)])
    trans = sum(c[k] * abs(Lk(m, k))**(T + 1) * sum(abs(x) for x in R[k]) for k in range(1, m + 1)) / 2
    okt &= dstat - Dm(trans.numerator) / Dm(trans.denominator) > ds[best] and second > ds[best]
    res[m] = best - 2 * m
print("6. best count minus 2m, m = 1..10 (exact for t <= 6m+40; every later t excluded):", res, " excluded:", okt)

# tracker #169. Agent-written exact and numerical checks for the cone's own switch (pure Python).
# Lattice: n surface cells, places = cells (i, j) of the square [0,1]^2 in (down radius, across radius),
# weight = exact area fraction of the cell inside the triangle {across <= down}: 1 below the diagonal,
# 1/2 on it, 0 above. Round trip seen from the surface: A = (1/n) * sum_z w_z K_z K_z^T.
from fractions import Fraction as F
import math

def gram(n, p, weight):
    G = [[F(0)]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            w = weight(i, j)
            if w == 0: continue
            K = [F(0)]*n; K[i] += p; K[j] += 1 - p
            for k in range(n):
                for l in range(n):
                    G[k][l] += w*K[k]*K[l]
    return G

half = lambda i, j: F(1) if j < i else (F(1,2) if j == i else F(0))
strict = lambda i, j: F(1) if j < i else F(0)

for n in range(1, 7):
    for p in [F(0), F(1,3), F(1,2), F(7,10), F(1)]:
        G = gram(n, p, half); c = p*(1-p); a = (1-p)**2; b = p**2
        for k in range(n):
            rho = (F(k) + F(1,2))/n
            for l in range(n):
                want = (n*(a + (b-a)*rho) if k == l else 0) + c
                assert G[k][l] == want
print("exact: Gram = n*diag(m(rho_k)) + c*J with rho_k = (k+1/2)/n, for n = 1..6, p in {0,1/3,1/2,7/10,1}")

def matvec(A, x): return [sum(a*xx for a, xx in zip(row, x)) for row in A]
def power(A, iters=4000):
    x = [1.0]*len(A)
    lam = 0
    for _ in range(iters):
        y = matvec(A, x); lam = max(y)/max(x); s = max(y); x = [v/s for v in y]
    num = sum(a*b for a, b in zip(x, matvec(A, x))); den = sum(v*v for v in x)
    return num/den, x

def latA(n, p):
    a, b, c = (1-p)**2, p**2, p*(1-p)
    return [[(a+(b-a)*(k+0.5)/n if k == l else 0) + c/n for l in range(n)] for k in range(n)]

# exact even split for small n: constant pattern 1/2-fold, zero-sum 1/4-fold
for n in [1, 2, 3, 4]:
    G = gram(n, F(1,2), half); A = [[x/n for x in row] for row in G]
    assert matvec(A, [F(1)]*n) == [F(1,2)]*n
    if n >= 2:
        z = [F(1), F(-1)] + [F(0)]*(n-2)
        assert matvec(A, z) == [x/4 for x in z]
print("exact even split, n = 1..4: constant pattern returned 1/2-fold, a zero-sum pattern 1/4-fold")
for n in [2, 3, 60]:
    Gs = gram(n, F(1,2), strict); As = [[float(x)/n for x in row] for row in Gs]
    print(f"strict lattice (no diagonal places), even split, n={n}: top {power(As)[0]:.6f}  (n-1)/(2n) = {(n-1)/(2*n):.6f}")

def mu_cont(p):
    a, b, c = (1-p)**2, p**2, p*(1-p)
    if abs(b-a) < 1e-15: return 0.5
    E = math.exp((b-a)/c)
    return (b*E - a)/(E - 1)

print(" p     mu(cont)   top(n=60)   top(n=300)  rim/A pred  rim/A(n=300)  secular(n=300)")
for p in [0.5, 0.6, 0.7, 0.9, 0.3, 0.1]:
    mu = mu_cont(p); a, b, c = (1-p)**2, p**2, p*(1-p)
    t60, _ = power(latA(60, p)); t300, v = power(latA(300, p))
    sec = c/300*sum(1/(t300 - (a+(b-a)*(k+0.5)/300)) for k in range(300))
    print(f"{p:.1f}  {mu:.6f}   {t60:.6f}    {t300:.6f}    {(mu-a)/(mu-b):.4f}      {v[-1]/v[0]:.4f}      {sec:.6f}")
    assert t60 <= mu + 1e-9 and t300 <= mu + 1e-9 and t60 <= t300 + 1e-9

for p in [0.5+1e-2, 0.5+1e-4, 0.5-1e-4]:
    print("limit check: p =", p, "mu =", mu_cont(p))

# continuum eigen-equation check by quadrature, p = 0.7
p = 0.7; a, b, c = (1-p)**2, p**2, p*(1-p); mu = mu_cont(p); N = 200000
print("continuum c*int 1/(mu-m) at p=0.7:", c*sum(1/(mu-(a+(b-a)*(k+0.5)/N)) for k in range(N))/N)

# round the axis, sharp casting, places uniform in volume, arrival per unit area (surface measure rho drho):
# multiplication part m3(rho) = p^2 rho + (1-p)^2 (1-rho^2)/(2 rho): unbounded at A when p < 1
for r in [0.1, 0.01, 0.001]:
    p = 0.5; print("axis: m3 at rho =", r, (p*p*r + (1-p)**2*(1-r*r)/(2*r)))

# smearing: kernel k(rho,s) = ln[ M (1-m) / (M - m) ], m = min, M = max; row integral = binary entropy
def ksm(r, s):
    m, M = min(r, s), max(r, s)
    return math.log(M*(1-m)/(M-m))
def quad(f, lo, hi, n=20000):
    h = (hi-lo)/n; return sum(f(lo+(i+0.5)*h) for i in range(n))*h
for r in [0.1, 0.3, 0.5, 0.8]:
    val = quad(lambda s: ksm(r, s), 0, r) + quad(lambda s: ksm(r, s), r, 1)
    H = -r*math.log(r)-(1-r)*math.log(1-r)
    print(f"smear row integral at {r}: {val:.6f}  entropy {H:.6f}")
for (r, s) in [(0.3, 0.6), (0.2, 0.25)]:
    m, M = min(r, s), max(r, s)
    val = quad(lambda y: (1/(M-y) - 1/(1-y)), 0, m)  # inner x-integral done exactly
    val2 = quad(lambda y: quad(lambda x: 1/(x-y)**2, M, 1, 2000), 0, m, 400)
    print("smear kernel", (r, s), "closed", ksm(r, s), "x-exact", val, "double", val2)
for N in [100, 200, 400]:
    h = 1/N; x = [(i+0.5)*h for i in range(N)]
    Km = [[ksm(x[i], x[j])*h if i != j else 0.0 for j in range(N)] for i in range(N)]
    for i in range(N):
        # cell integral across the log singularity: int over |s-x|<h/2 of ln(M(1-m)/(M-m)) ~ h*(ln(x(1-x)) - ln(h/2) + 1)
        Km[i][i] = h*(math.log(x[i]*(1-x[i])) - math.log(h/2) + 1)
    t, v = power(Km, 600)
    print(f"smear N={N}: top {t:.5f}, pattern A-cell/mid {v[0]/v[N//2]:.4f}, rim-cell/mid {v[-1]/v[N//2]:.4f}")

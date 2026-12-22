# tracker #174. Agent-written (alpha-trion, session e13cf057, 2026-11-12). Float checks of the
# encoding only (no data): (a) statement 5, the flat-slice arrivals lean the proved way at every
# gain tried; (b) statement 6, the off-A share of the lit state's arrivals round the axis against
# the proved bound (p(1-p) hsum + mu*eps/(1+eps))/gapN, and the share of a level sending's
# arrivals (the far-above limit of axis_offShare_ge_far). Response g(b) = gam*b/(1+b), share 1.
# The lattice functions below are copied unchanged from before_brief.py.
def lattice(n, p):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    mid = [(k + 0.5) / n for k in range(n)]
    return pl, tri, mid
def apply(pl, a, w, p, e, n):
    arr = [0.0] * n
    for x, (i, j) in enumerate(pl):
        t = a[x] * e[x]; arr[i] += p * t; arr[j] += (1 - p) * t
    D = [w[k] * arr[k] for k in range(n)]
    return [p * D[i] + (1 - p) * D[j] for (i, j) in pl], D
def setup(n, p, axis):
    pl, tri, mid = lattice(n, p)
    if axis:
        a = [tri[x] * mid[pl[x][0]] / n**2 for x in range(len(pl))]; w = [n / mid[k] for k in range(n)]; area = [mid[k] / n for k in range(n)]
    else:
        a = tri; w = [1.0 / n] * n; area = [1.0 / n] * n
    return pl, a, w, area
def top(pl, a, w, p, n, iters=3000):
    v = [1.0] * len(pl); lam = 1
    for _ in range(iters):
        b, _ = apply(pl, a, w, p, v, n); lam = max(b); v = [x / lam for x in b]
    return lam, v
def lit(pl, a, w, p, n, gam, iters=100000, tol=1e-12):
    e = [gam] * len(pl)
    for _ in range(iters):
        b, D = apply(pl, a, w, p, e, n)
        e2 = [gam * x / (1 + x) for x in b]
        d = max(abs(u - v) for u, v in zip(e, e2)); e = e2
        if d < tol: break
    return e, D
def hsum(n): return sum(1.0 / (l + 0.5) for l in range(n))
def gapN(n, p): return p*p/(2*n) + (1-p)**2*(n - 1/(2*n)) - (p*p + (1-p)**2*n/3)
def offA(D, area): 
    tot = sum(a*d*d for a, d in zip(area, D)); return 1 - area[0]*D[0]**2/tot
print("(a) FLAT slice: are the lit state's arrivals strictly monotone the proved way?")
for p in (0.7, 0.3, 0.55, 0.45):
    n = 12; pl, a, w, area = setup(n, p, False); lam, v = top(pl, a, w, p, n)
    res = []
    for mult in (1.02, 1.2, 2.0, 5.0, 20.0):
        e, D = lit(pl, a, w, p, n, mult / lam)
        diffs = [D[k+1] - D[k] for k in range(n-1)]
        ok = all(d > 0 for d in diffs) if p > 0.5 else all(d < 0 for d in diffs)
        res.append(f"x{mult}:{'ok' if ok else 'FAIL'} min|step|={min(abs(d) for d in diffs):.2e}")
    print(f" p={p}: " + " | ".join(res))
print("(b) ROUND THE AXIS, p=0.5: off-A share of lit arrivals vs proved bound; level-sending share")
p = 0.5
for n in (10, 20, 40, 80):
    pl, a, w, area = setup(n, p, True); lam, v = top(pl, a, w, p, n)
    _, DA = apply(pl, a, w, p, [1.0]*len(pl), n)
    out = []
    for mult in (1.02, 1.5, 3.0, 10.0):
        e, D = lit(pl, a, w, p, n, mult / lam)
        eps = mult - 1
        bound = (p*(1-p)*hsum(n) + lam*eps/(1+eps)) / gapN(n, p)
        out.append(f"x{mult}: share={offA(D, area):.3f} bound={bound:.3f}")
    print(f" n={n} mu={lam:.4f} gapN={gapN(n,p):.3f} level-sending share={offA(DA, area):.3f} | " + " | ".join(out))

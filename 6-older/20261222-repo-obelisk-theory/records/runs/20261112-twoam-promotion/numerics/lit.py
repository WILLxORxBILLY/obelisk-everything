# tracker #182. Agent-written (session e13cf057, 2026-11-12). Helper: the lattices and the loop (copy of records/runs/20261112-shape-near-switch/numerics/lit.py).
# Cheap test A (pure python): the lit state of the cone, uniform share; flat slice and round the axis.
# Uses the factorisation T e = K * (w * (K^T (a*e))) so no big matrix is formed.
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
if __name__=="__main__":
    print("FLAT slice, even split: is the lit state level across places?")
    for n in (6, 12):
        pl, a, w, area = setup(n, 0.5, False); lam, v = top(pl, a, w, 0.5, n)
        for gam in (2.05, 2.5, 4.0, 10.0):
            e, D = lit(pl, a, w, 0.5, n, gam)
            print(f" n={n} gam={gam}: lam={lam:.6f} e min={min(e):.8f} max={max(e):.8f} level root={(gam*lam-1)/lam:.8f}")
    print("FLAT slice, p=0.7: lit state against the leading place pattern")
    n = 12; pl, a, w, area = setup(n, 0.7, False); lam, v = top(pl, a, w, 0.7, n)
    for mult in (1.02, 1.2, 2.0, 5.0):
        e, D = lit(pl, a, w, 0.7, n, mult / lam); r = [x / y for x, y in zip(e, v)]
        print(f" gam*lam={mult}: e/v max/min={max(r)/min(r):.4f}; arrival density rim/A={D[-1]/D[0]:.4f}")
    print("ROUND THE AXIS, even split: share (area x density^2) of arrivals off the band at A")
    for n in (10, 20, 40):
        pl, a, w, area = setup(n, 0.5, True); lam, v = top(pl, a, w, 0.5, n)
        _, Dv = apply(pl, a, w, 0.5, v, n)
        sv = 1 - area[0] * Dv[0]**2 / sum(area[k] * Dv[k]**2 for k in range(n))
        out = []
        for mult in (1.02, 1.5, 3.0, 10.0):
            e, D = lit(pl, a, w, 0.5, n, mult / lam)
            s = 1 - area[0] * D[0]**2 / sum(area[k] * D[k]**2 for k in range(n))
            r = [x / y for x, y in zip(e, v)]
            col0 = [e[x] for x, (i, j) in enumerate(pl) if j == 0]; rest = [e[x] for x, (i, j) in enumerate(pl) if j != 0]
            out.append(f"x{mult}: offA={s:.3f} e(col0) mean={sum(col0)/len(col0):.3g} e(rest) max={max(rest):.3g}")
        print(f" n={n} lam={lam:.4f} leading offA={sv:.4f} | " + " | ".join(out))

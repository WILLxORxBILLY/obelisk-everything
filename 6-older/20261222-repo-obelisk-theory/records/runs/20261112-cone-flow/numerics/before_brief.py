# tracker #180. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# Cheap test: the flat-slice cone with stores at an even split, in continuous time (C-058's system, scale 1/n).
# Starts that are NOT level but everywhere above (below) the middle level state: do they end at the upper level state (silence)?
import random, math
def lattice(n):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    return pl, tri
def field(pl, tri, n, kap, lam, gam, c, e, st):
    arr = [0.0] * n
    for x, (i, j) in enumerate(pl):
        t = tri[x] * e[x] / n; arr[i] += 0.5 * t; arr[j] += 0.5 * t
    back = [min(max(st[k], 0.0), 1.0) * arr[k] for k in range(n)]
    de = []
    for x, (i, j) in enumerate(pl):
        b = 0.5 * back[i] + 0.5 * back[j]; de.append(c * (gam * b / (1 + b) - e[x]))
    ds = [kap * (1 - min(max(st[k], 0.0), 1.0)) * arr[k] - lam * st[k] for k in range(n)]
    return de, ds
def run(pl, tri, n, kap, lam, gam, c, e, st, T=200.0, h=0.02):
    t = 0.0
    while t < T:
        k1 = field(pl, tri, n, kap, lam, gam, c, e, st)
        e2 = [a + h/2*b for a, b in zip(e, k1[0])]; s2 = [a + h/2*b for a, b in zip(st, k1[1])]
        k2 = field(pl, tri, n, kap, lam, gam, c, e2, s2)
        e = [a + h*b for a, b in zip(e, k2[0])]; st = [a + h*b for a, b in zip(st, k2[1])]; t += h
    return e, st
kap, lam, gam = 1.0, 0.25, 6.0
q = math.sqrt((gam/2 - 1)**2 - 4*lam/kap); em, eu = (gam/2 - 1 - q)/2, (gam/2 - 1 + q)/2
um, uu = 2*em, 2*eu; sm, su = kap*em/(kap*em + lam), kap*eu/(kap*eu + lam)
print(f"middle level state: sending {um:.4f}, store {sm:.4f}; upper level state: sending {uu:.4f}, store {su:.4f}")
random.seed(3)
for n in (3, 6):
    pl, tri = lattice(n)
    for c in (0.2, 1.0, 5.0):
        res = []
        for trial in range(6):
            e0 = [um * (1.02 + 3 * random.random()) for _ in pl]; s0 = [min(1.0, sm * (1.02 + random.random())) for _ in range(n)]
            e, st = run(pl, tri, n, kap, lam, gam, c, e0, s0)
            res.append("U" if max(abs(x - uu) for x in e) < 1e-3 and max(abs(x - su) for x in st) < 1e-3 else "?")
        for trial in range(6):
            e0 = [um * 0.98 * random.random() for _ in pl]; s0 = [sm * 0.98 * random.random() for _ in range(n)]
            e, st = run(pl, tri, n, kap, lam, gam, c, e0, s0)
            res.append("0" if max(e) < 1e-3 and max(st) < 1e-3 else "?")
        mixed = []
        for trial in range(8):
            e0 = [um * (0.3 + 2.5 * random.random()) for _ in pl]; s0 = [min(1.0, sm * (0.3 + 2 * random.random())) for _ in range(n)]
            e, st = run(pl, tri, n, kap, lam, gam, c, e0, s0, T=400.0)
            mixed.append("U" if max(abs(x - uu) for x in e) < 1e-3 else ("0" if max(e) < 1e-3 else f"other(min={min(e):.3f},max={max(e):.3f})"))
        print(f" n={n} rate={c}: six starts everywhere above, six everywhere below -> {''.join(res)}; eight starts neither above nor below everywhere -> {' '.join(mixed)}")

# tracker #175. Agent-written (alpha-trion subagent for session e13cf057, 2026-11-12).
# Owner's float checks of the encoding only (no data). Pure python.
# Part A: reproduce the pre-brief least gains round the axis (density convention, kappa=1, lam=1/4,
#   p=1/2) and set them beside the proved lower and upper bounds.
# Part B: the same for the total-arrivals convention (stores see total arrival at the band).
# Part C: flat slice, two cells, even split: all resting states (a, b, c) on places (0,0),(1,0),(1,1).
import math
kap, lam = 1.0, 0.25
def lattice(n):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    return pl, tri
def axis(n, omega):
    pl, tri = lattice(n)
    mid = [(k + 0.5) / n for k in range(n)]
    vol = [tri[x] * mid[pl[x][0]] / n**2 for x in range(len(pl))]
    area = [mid[k] / n for k in range(n)]
    om = [1 / area[k] if omega == 'density' else 1.0 for k in range(n)]
    return pl, vol, area, om
def send(n, p, sc, gam, e, A):
    pl, vol, area, om = A
    tot = [0.0] * n
    for x, (i, j) in enumerate(pl):
        t = vol[x] * e[x]; tot[i] += p * t; tot[j] += (1 - p) * t
    I = [sc * om[k] * tot[k] for k in range(n)]
    sb = [kap * I[k] ** 2 / (kap * I[k] + lam) if I[k] > 0 else 0.0 for k in range(n)]
    rk = [sb[k] / (area[k] * sc * om[k]) for k in range(n)]
    out = []
    for (i, j) in pl:
        b = p * rk[i] + (1 - p) * rk[j]; out.append(gam * b / (1 + b))
    return out
def lit(n, p, sc, gam, A, iters=6000):
    e = [gam] * len(A[0])
    for _ in range(iters):
        e2 = send(n, p, sc, gam, e, A)
        d = max(abs(u - v) for u, v in zip(e, e2)); e = e2
        if d < 1e-12: break
    return max(e) > 1e-6
def fold(n, p, sc, omega, hi=50.0):
    A = axis(n, omega); lo = 0.0
    for _ in range(36):
        g = (lo + hi) / 2
        if lit(n, p, sc, g, A): hi = g
        else: lo = g
    return hi
print("A. density convention, sc=1, kappa=1, lam=1/4")
for p in (0.5,):
    for n in (5, 10, 20, 40):
        f = fold(n, p, 1.0, 'density')
        cn = n - 1 / (2 * n)
        up = (1 + 2 * math.sqrt((1 - p) * lam / kap)) / ((1 - p) ** 2 * cn)
        Mb = p + (1 - p) * cn
        lo = (1 + 2 * math.sqrt(lam / kap)) / Mb
        print(f" p={p} n={n}: least gain with a lit state ~ {f:.4f} (n*gain {n*f:.3f}); proved lower bound {lo:.4f}, proved upper bound {up:.4f}")
print("B. total-arrivals convention, sc=1")
for p in (0.5,):
    for n in (5, 10, 20, 40):
        f = fold(n, p, 1.0, 'total', hi=200.0)
        cn = n - 1 / (2 * n)
        A = (1 - p) ** 2 * cn
        up = (1 + 2 * math.sqrt(A * lam * 2 * n * n / (kap * (1 - p) * cn))) / A
        lo = math.sqrt(8 * lam / ((1 + p) * kap))
        print(f" p={p} n={n}: least gain ~ {f:.4f}; proved n-free lower bound {lo:.4f}; proved upper bound {up:.4f}")
print("C. flat slice, n=2, p=1/2: resting states (a,b,c), sc = 1/2 (kEff = kappa)")
def flat2(gam, sc=0.5):
    def phi(t):  # what a cell sends back at rest, read per (sc n), at total level t = (sum of two)/2
        I = sc * t  # arrivals at a cell: sc * (sum of the two places' area-weighted sendings) = sc * t
        return (kap * I * I / (kap * I + lam)) / (sc * 2) if I > 0 else 0.0
    G = lambda b: gam * b / (1 + b) if b > 0 else 0.0
    # unknowns u=(a+b)/2, v=(b+c)/2 ; a=G(phi(u)), c=G(phi(v)), b=G((phi(u)+phi(v))/2)
    def F(u, v):
        a = G(phi(u)); c = G(phi(v)); b = G((phi(u) + phi(v)) / 2)
        return (a + b) / 2 - u, (b + c) / 2 - v
    sols = set()
    N = 220
    top = gam
    for iu in range(N):
        for iv in range(N):
            u = top * (iu + 0.5) / N; v = top * (iv + 0.5) / N
            # Newton from grid point
            for _ in range(60):
                f1, f2 = F(u, v); h = 1e-7
                a11 = (F(u + h, v)[0] - f1) / h; a12 = (F(u, v + h)[0] - f1) / h
                a21 = (F(u + h, v)[1] - f2) / h; a22 = (F(u, v + h)[1] - f2) / h
                det = a11 * a22 - a12 * a21
                if abs(det) < 1e-14: break
                du = (f1 * a22 - f2 * a12) / det; dv = (a11 * f2 - a21 * f1) / det
                u -= du; v -= dv
                if u < 0 or v < 0 or u > 2 * top or v > 2 * top: break
                if abs(du) + abs(dv) < 1e-13: break
            f1, f2 = F(u, v)
            if 0 <= u and 0 <= v and abs(f1) + abs(f2) < 1e-10:
                a = G(phi(u)); c = G(phi(v)); b = G((phi(u) + phi(v)) / 2)
                sols.add((round(a, 6), round(b, 6), round(c, 6)))
    return sorted(sols)
for gam in (3.0, 4.0, 4.2, 5.0, 6.0, 8.0, 12.0, 30.0, 100.0, 1000.0):
    s = flat2(gam)
    print(f" gain {gam}: {len(s)} resting states: {s}")

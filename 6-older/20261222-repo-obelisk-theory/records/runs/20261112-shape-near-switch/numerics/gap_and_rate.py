# tracker #177. Agent-written (alpha-trion for session e13cf057, 2026-11-12).
# Float checks of the encoding only (no data): (a) the rate at which the lit state's shape
# approaches the leading pattern for a response bending at first order (gamma*b/(1+b)) and at
# second order (tanh(gamma*b)); (b) the surface gap (largest and second-largest value of the
# lattice round trip) in the flat slice and round the axis; (c) the ratio vmax/vmin of the place
# pattern; (d) the off-A share of the lit state's arrivals against the leading pattern's.
# Pure python (numpy is not installed here). Uses lit.py from this folder.
import math, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from lit import setup, top, apply

def jacobi(A, tol=1e-13, sweeps=100):
    n = len(A); A = [row[:] for row in A]
    for _ in range(sweeps):
        off = sum(A[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < tol: break
        for p in range(n):
            for q in range(p + 1, n):
                if abs(A[p][q]) < 1e-300: continue
                th = (A[q][q] - A[p][p]) / (2 * A[p][q])
                t = (1 if th >= 0 else -1) / (abs(th) + math.sqrt(th * th + 1))
                c = 1 / math.sqrt(t * t + 1); s = t * c
                for k in range(n):
                    akp, akq = A[k][p], A[k][q]
                    A[k][p] = c * akp - s * akq; A[k][q] = s * akp + c * akq
                for k in range(n):
                    apk, aqk = A[p][k], A[q][k]
                    A[p][k] = c * apk - s * aqk; A[q][k] = s * apk + c * aqk
    return sorted((A[i][i] for i in range(n)), reverse=True)

def surface_matrix(n, p, axis):
    # symmetric form s^{-1/2} G s^{-1/2}, G = sum_z a(z) K(z,k) K(z,l), s = surface weight
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    mid = [(k + 0.5) / n for k in range(n)]
    G = [[0.0] * n for _ in range(n)]
    for x, (i, j) in enumerate(pl):
        a = tri[x] * mid[i] / n ** 2 if axis else tri[x] / n
        Kx = {}
        Kx[i] = Kx.get(i, 0) + p; Kx[j] = Kx.get(j, 0) + (1 - p)
        for k, u in Kx.items():
            for l, w in Kx.items():
                G[k][l] += a * u * w
    s = [mid[k] / n for k in range(n)] if axis else [1.0] * n
    return [[G[k][l] / math.sqrt(s[k] * s[l]) for l in range(n)] for k in range(n)], mid

def lit_state(pl, a, w, p, n, gam, v, resp, iters=400000, tol=1e-15):
    e = [x * 1e-3 for x in v]
    for _ in range(iters):
        b, D = apply(pl, a, w, p, e, n)
        e2 = [resp(gam, x) for x in b]
        d = max(abs(u - x) for u, x in zip(e, e2)); e = e2
        if d < tol * max(e2): break
    return e, D

def shape(e, v, a):
    # weighted decomposition e = alpha v + w; returns |w|_a / |e|_a and the place-by-place spread
    ev = sum(ai * x * y for ai, x, y in zip(a, e, v)); vv = sum(ai * y * y for ai, y in zip(a, v))
    al = ev / vv; w = [x - al * y for x, y in zip(e, v)]
    ww = sum(ai * x * x for ai, x in zip(a, w)); ee = sum(ai * x * x for ai, x in zip(a, e))
    r = [x / y for x, y in zip(e, v)]
    return math.sqrt(ww / ee), max(r) / min(r) - 1

print("tracker #177. Agent-written float checks of the encoding (alpha-trion, session e13cf057, 2026-11-12); output of gap_and_rate.py")
rat = lambda gam, b: gam * b / (1 + b)
tnh = lambda gam, b: math.tanh(gam * b)

print("(a) rate: |w|/|e| (weighted) and spread of e/v minus one, divided by eps")
for axis, p, n in ((False, 0.7, 12), (True, 0.5, 10)):
    pl, a, w, area = setup(n, p, axis); lam, v = top(pl, a, w, p, n, iters=6000)
    for name, resp in (("gamma b/(1+b)", rat), ("tanh(gamma b)", tnh)):
        out = []
        for eps in (0.1, 0.05, 0.02, 0.01, 0.005):
            e, D = lit_state(pl, a, w, p, n, (1 + eps) / lam, v, resp)
            th, sp = shape(e, v, a)
            out.append(f"eps={eps}: |w|/|e|/eps={th/eps:.3f} spread/eps={sp/eps:.3f}")
        print(("axis" if axis else "flat"), f"p={p} n={n} {name}: " + "; ".join(out))

print("(b) surface values: largest mu, second nu2, relative gap (mu-nu2)/mu; flat also max m(mid)")
for axis in (False, True):
    for p in ((0.5, 0.7, 0.3) if not axis else (0.5, 0.7)):
        out = []
        for n in ((6, 12, 24, 48) if not axis else (10, 20, 40, 80)):
            M, mid = surface_matrix(n, p, axis); ev = jacobi(M)
            extra = ""
            if not axis:
                extra = f" maxm={max(p*p*r+(1-p)**2*(1-r) for r in mid):.5f}"
            out.append(f"n={n}: mu={ev[0]:.5f} nu2={ev[1]:.5f} gap={(ev[0]-ev[1])/ev[0]:.4f}{extra}")
        print(("axis" if axis else "flat"), f"p={p}: " + " | ".join(out))

print("(c) place pattern bounds vmax/vmin and (d) off-A share round the axis, even split")
for n in (10, 20, 40):
    pl, a, w, area = setup(n, 0.5, True); lam, v = top(pl, a, w, 0.5, n, iters=6000)
    _, Dv = apply(pl, a, w, 0.5, v, n)
    offv = 1 - area[0] * Dv[0] ** 2 / sum(area[k] * Dv[k] ** 2 for k in range(n))
    out = []
    for eps in (0.1, 0.02, 0.005):
        e, D = lit_state(pl, a, w, 0.5, n, (1 + eps) / lam, v, rat)
        off = 1 - area[0] * D[0] ** 2 / sum(area[k] * D[k] ** 2 for k in range(n))
        out.append(f"eps={eps}: offA(lit)={off:.5f} diff/eps={(off-offv)/eps:+.4f}")
    print(f"n={n}: vmax/vmin={max(v)/min(v):.3f} offA(leading)={offv:.5f} | " + " | ".join(out))

print("(e) the proved bound against the computed part off the leading pattern, response gamma b/(1+b),")
print("    bend constants on (0, 1): c1 = gamma/2, c2 = gamma (rat_bend), so Q = c2 vmax/(c1 vmin) = 2 vmax/vmin;")
print("    proved: |perp|/|e| <= rho/kappa, rho = Q eps/(1 + eps - Q eps), kappa = 1 - (1 + eps) nu2/mu,")
print("    valid when 2 eps vmax/vmin/(1 + eps) < 1 (Y < delta = 1) and Q eps < 1 + eps and kappa > 0")
for axis, p, n in ((False, 0.7, 12), (False, 0.5, 12), (True, 0.5, 10)):
    pl, a, w, area = setup(n, p, axis); lam, v = top(pl, a, w, p, n, iters=6000)
    M, mid = surface_matrix(n, p, axis); ev = jacobi(M); r2 = ev[1] / ev[0]
    R = max(v) / min(v); Q = 2 * R
    out = []
    for eps in (0.1, 0.01, 0.001):
        e, D = lit_state(pl, a, w, p, n, (1 + eps) / lam, v, rat)
        th, sp = shape(e, v, a)
        ok = (2 * eps * R / (1 + eps) < 1) and (Q * eps < 1 + eps)
        kap = 1 - (1 + eps) * r2
        bound = (Q * eps / (1 + eps - Q * eps)) / kap if ok and kap > 0 else float('nan')
        out.append(f"eps={eps}: computed={th:.2e} proved={bound:.2e}")
    print(("axis" if axis else "flat"), f"p={p} n={n} vmax/vmin={R:.3f} nu2/mu={r2:.4f}: " + "; ".join(out))

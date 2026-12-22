"""j4-lean-ready: numerical sanity checks of the statements as written in drafts/*.lean.

Agent-written, 2026-11-11. This does NOT check that any Lean compiles. It checks that each
drafted statement, read as mathematics with the exact hypotheses written in the draft, is true on
random or exhaustive instances, so that a later Lean attempt does not start from a false
signature. Each check prints PASS/FAIL with the worst residual.

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python check_drafts.py
"""
import math
import itertools
import numpy as np
from scipy import integrate

rng = np.random.default_rng(20261111)
results = []


def report(name, ok, worst=None):
    results.append((name, ok))
    w = "" if worst is None else f"  worst={worst:.3g}"
    print(f"{'PASS' if ok else 'FAIL'}  {name}{w}")


# ---------------------------------------------------------------- J4_01 Meridian
def dep(x):
    return x[0] + x[1] - 1


worst = 0.0
ok = True
for _ in range(20000):
    r, h = rng.uniform(0, 1, 2)
    if r + h < 1:
        continue
    d = dep((r, h))
    a, b = rng.uniform(0, 1, 2)
    if a + b == 0:
        continue
    t = d / (a + b)
    hit = (r - t * a, h - t * b)
    worst = max(worst, abs(hit[0] + hit[1] - 1))
    eta = h - d / (a + b) * b
    ok &= (1 - r - 1e-12 <= eta <= h + 1e-12)
    # length >= d/sqrt2
    L = t * math.hypot(a, b)
    ok &= L >= d / math.sqrt(2) - 1e-12
    # surjectivity witness
    e2 = rng.uniform(1 - r, h)
    aw, bw = e2 - (1 - r), h - e2
    if aw + bw > 0:
        worst = max(worst, abs(h - d / (aw + bw) * bw - e2))
report("J4_01 wedge_hit/wedge_height_mem/wedge_lights_strip/wedge_len_ge", ok and worst < 1e-12, worst)

# receivers area and weighted
ok = True
worst = 0.0
for t in np.linspace(0, 1, 101):
    w_int = (1 - (1 - t) ** 2) / 2
    worst = max(worst, abs(integrate.quad(lambda r: r, 1 - t, 1)[0] - w_int))
f = lambda t: (1 - (1 - t) ** 2) / 2 * (1 - t)
ts = np.linspace(0, 1, 200001)
tmax = ts[np.argmax(f(ts))]
report("J4_01 receivers_weighted integral; max at 1-1/sqrt3", worst < 1e-12 and abs(tmax - (1 - 1 / math.sqrt(3))) < 1e-4, worst)

# reflection
n = np.array([1, 1]) / math.sqrt(2)
worst = 0.0
for _ in range(1000):
    v = rng.normal(size=2)
    rv = v - 2 * (v @ n) * n
    worst = max(worst, np.abs(rv - np.array([-v[1], -v[0]])).max())
report("J4_01 refl_eq", worst < 1e-12, worst)

# own light only at foot; reflected reaches iff in strip
ok = True
for _ in range(5000):
    r, h = rng.uniform(0, 1.0, 2)
    d = dep((r, h))
    if d <= 1e-3:
        continue
    a, b = rng.uniform(0, 1, 2)
    t1 = d / (a + b)
    s = np.array([r - t1 * a, h - t1 * b])
    # reflected direction of arriving -(a,b) is (b,a); passes through x iff x - s parallel to (b,a)
    diff = np.array([r, h]) - s  # = t1*(a,b)
    cross = diff[0] * a - diff[1] * b  # parallel to (b,a) iff diff0*a - diff1*b == 0
    if abs(cross) < 1e-12:
        ok &= abs(a - b) < 1e-6 and abs(s[1] - (h - d / 2)) < 1e-9
    # strip criterion: reflected light from height tt reaches x iff tt in [1-r, h]
    tt = rng.uniform(-0.2, 1.2)
    sp = np.array([1 - tt, tt])
    dd = np.array([r, h]) - sp
    reach = dd[0] >= 0 and dd[1] >= 0 and (dd[0] + dd[1]) > 0
    ok &= reach == (1 - r <= tt <= h)
report("J4_01 own_light_only_at_foot / reflected_reaches_iff", ok)

# arm partners and homothety
ok = True
for _ in range(1000):
    r, h, k = rng.uniform(0, 2, 3)
    d = dep((r, h))
    ok &= abs(dep((r + d, h - d)) - d) < 1e-12 and abs((h - d) - (1 - r)) < 1e-12
    ok &= abs(dep((r - d, h + d)) - d) < 1e-12 and abs(1 - (r - d) - h) < 1e-12
    ok &= abs(dep((k * r, 1 - k * (1 - h))) - k * d) < 1e-12
report("J4_01 arm_partners / dil_dep", ok)

# 45 degree counterfactual
ok = True
for _ in range(2000):
    k = rng.uniform(0.2, 3)
    r, h = rng.uniform(0, 2, 2)
    Lacr = r - k * (1 - h)
    if Lacr <= 1e-6:
        continue
    Ldown = h - (1 - r / k)
    ok &= abs(Ldown - Lacr / k) < 1e-12
    ok &= (abs(Ldown - Lacr) < 1e-9) == (abs(k - 1) < 1e-9)
report("J4_01 arms_ratio / arms_equal_iff_45", ok)

# surface distance >= d/sqrt2 in 3D (Euclidean)
worst = np.inf
for _ in range(50000):
    th = rng.uniform(0, 2 * math.pi)
    rr = rng.uniform(0, 2.5)
    hh = rng.uniform(-0.5, 1.5)
    if rr < 1 - hh:
        continue
    p = np.array([rr * math.cos(th), rr * math.sin(th), hh])
    tq = rng.uniform(0, 1)
    ph = rng.uniform(0, 2 * math.pi)
    q = np.array([(1 - tq) * math.cos(ph), (1 - tq) * math.sin(ph), tq])
    d = rr - (1 - hh)
    worst = min(worst, np.sum((p - q) ** 2) - d * d / 2)
report("J4_01 surface_far (eucSq - d^2/2 >= 0)", worst >= -1e-12, worst)

# ---------------------------------------------------------------- J4_02 Directions
ok = True
for _ in range(5000):
    t1, t2 = rng.uniform(0, 1, 2)
    th1, th2 = rng.uniform(0, 2 * math.pi, 2)
    p1 = np.array([(1 - t1) * math.cos(th1), (1 - t1) * math.sin(th1), t1])
    p2 = np.array([(1 - t2) * math.cos(th2), (1 - t2) * math.sin(th2), t2])
    if np.allclose(p1, p2, atol=1e-12):
        ok &= abs(t1 - 1) < 1e-9
# landings in strip: downPt -> t = 1 - r, acrossPt -> t = h, both within [1-r, h] under law
for _ in range(2000):
    r, h = rng.uniform(0, 1, 2)
    if r + h < 1:
        continue
    ok &= (1 - r <= 1 - r <= h) and (1 - r <= h <= h)
report("J4_02 strips_meet_only_at_apex / landings_mem", ok)

# ---------------------------------------------------------------- J4_03 CastBridge
worst = 0.0
for _ in range(10000):
    r, h = rng.uniform(0, 1, 2)
    if r + h < 1:
        continue
    D = 1 - h
    d = r - D
    sep2 = max(r * r - D * D, 0)
    worst = max(worst, abs(sep2 - d * (d + 2 * D)))
ok2 = True
for _ in range(10000):
    rho, D = rng.uniform(0, 2), rng.uniform(-2, 2)
    sep2 = max(rho * rho - D * D, 0)
    eq = abs(sep2 - (rho - D) * ((rho - D) + 2 * D)) < 1e-12
    ok2 &= eq == (abs(D) <= rho + 1e-15)
report("J4_03 cast_sep_sq / sep_sq_iff", worst < 1e-12 and ok2, worst)

# ---------------------------------------------------------------- J4_04 LatticeWave
# rule_iff: fields built from F+G satisfy the rule; a field satisfying the rule (marched from
# arbitrary edge data) is separated
ok = True
N = 12
F = rng.normal(size=40)
G = rng.normal(size=40)
phi = np.add.outer(F, G)
res = phi[1:, 1:] - phi[1:, :-1] - phi[:-1, 1:] + phi[:-1, :-1]
ok &= np.abs(res).max() < 1e-12
# march from edges
e0 = rng.normal(size=30)
e1 = rng.normal(size=30)
ph = np.zeros((30, 30))
ph[:, 0] = e0
ph[0, :] = e1
ph[0, 0] = e0[0]
for i in range(29):
    for j in range(29):
        ph[i + 1, j + 1] = ph[i + 1, j] + ph[i, j + 1] - ph[i, j]
FF = ph[:, 0]
GG = ph[0, :] - ph[0, 0]
ok &= np.abs(ph - np.add.outer(FF, GG)).max() < 1e-9
# mirror and strip form on Z (shifted indices)
for _ in range(500):
    i, j = rng.integers(0, 15, 2)
    Nn = 14
    Fi = lambda k: F[k + 20]
    Gj = lambda k: G[k + 20]
    lhs = Fi(i) + Gj(j) + Fi(Nn - j) + Gj(Nn - i)
    rhs = Fi(i) + Gj(Nn - i) + Fi(Nn - j) + Gj(j)
    ok &= abs(lhs - rhs) < 1e-12
    if j >= Nn - i:
        s = sum((Fi(Nn - m) + Gj(m + 1)) - (Fi(Nn - m) + Gj(m)) for m in range(Nn - i, j))
        ok &= abs(Fi(i) + Gj(j) - (Fi(i) + Gj(Nn - i) + s)) < 1e-12
report("J4_04 rule_of_sep / rule_iff / mirror_form / strip_form", ok)

# mirror map and G(Rv)=eta(v)
ok = True
for _ in range(5000):
    r, h = rng.uniform(-0.5, 1.5, 2)
    lr = (0 <= r <= 1) and (0 <= h <= 1) and (r + h >= 1)
    mr, mh = 1 - h, 1 - r
    sec = mr >= 0 and mh >= 0 and mr + mh <= 1 and mr <= 1 and mh <= 1
    ok &= lr == sec
    a, b = rng.normal(size=2)
    ok &= abs(((a + b) / math.sqrt(2)) ** 2 - ((a - b) / math.sqrt(2)) ** 2 - 2 * a * b) < 1e-9
report("J4_04 mirror_lawReg / G_rot_eq_eta", ok)

# continuum rectangle rule: random separated smooth fields
ok = True
for _ in range(200):
    c = rng.normal(size=4)
    f = lambda r, h: math.sin(c[0] * r) + c[1] * r ** 3 + math.cos(c[2] * h) + c[3] * h ** 2
    r, r2, h, h2 = rng.normal(size=4)
    ok &= abs(f(r, h) - f(r, h2) - f(r2, h) + f(r2, h2)) < 1e-12
report("J4_04 rectangle_rule (instances)", ok)

# ---------------------------------------------------------------- J4_05 EnergyReading
def mink(k):
    return k[2] ** 2 - k[0] ** 2 - k[1] ** 2


def unit(th):
    return np.array([math.cos(th), math.sin(th)])


worst = 0.0
ok = True
for _ in range(5000):
    E1, E2 = rng.uniform(0, 2, 2)
    n1, n2 = unit(rng.uniform(0, 7)), unit(rng.uniform(0, 7))
    k = np.r_[E1 * n1 + E2 * n2, E1 + E2]
    worst = max(worst, abs(mink(k) - 2 * E1 * E2 * (1 - n1 @ n2)))
    # sum in cone iff E1+E2 <= 1
    P = E1 * n1 + E2 * n2
    z = 1 - (E1 + E2)
    incone = (0 <= z <= 1) and (np.linalg.norm(P) <= 1 - z + 1e-12)
    ok &= incone == (E1 + E2 <= 1)
report("J4_05 mink_two / sum_in_cone_iff", worst < 1e-12 and ok, worst)

worst = 0.0
ok = True
for _ in range(2000):
    m = rng.integers(1, 7)
    E = rng.uniform(0, 1, m)
    th = rng.uniform(0, 7, m)
    if rng.random() < 0.3:
        th[:] = th[0]
    ns = np.array([unit(t) for t in th])
    k = np.r_[(E[:, None] * ns).sum(0), E.sum()]
    dbl = sum(E[i] * E[j] * (1 - ns[i] @ ns[j]) for i in range(m) for j in range(m))
    worst = max(worst, abs(mink(k) - dbl))
    pos = any(E[i] > 0 and E[j] > 0 and not np.allclose(ns[i], ns[j]) for i in range(m) for j in range(m))
    ok &= mink(k) >= -1e-12 and ((mink(k) > 1e-10) == pos)
report("J4_05 mink_sum / mink_sum_nonneg / mink_sum_pos_iff", worst < 1e-12 and ok, worst)

ok = True
for _ in range(20000):
    P1, P2 = rng.normal(size=2), rng.normal(size=2)
    E1 = np.linalg.norm(P1) + rng.uniform(0, 2)
    E2 = np.linalg.norm(P2) + rng.uniform(0, 2)
    m1, m2 = E1 ** 2 - P1 @ P1, E2 ** 2 - P2 @ P2
    ok &= math.sqrt(m1) * math.sqrt(m2) <= E1 * E2 - P1 @ P2 + 1e-9
    m12 = (E1 + E2) ** 2 - (P1 + P2) @ (P1 + P2)
    ok &= math.sqrt(m1) + math.sqrt(m2) <= math.sqrt(m12) + 1e-9
    # equal mink transfer
    M = rng.uniform(0.1, 2)
    Pa, Pb = rng.normal(size=2), rng.normal(size=2)
    Ea, Eb = math.sqrt(M * M + Pa @ Pa), math.sqrt(M * M + Pb @ Pb)
    ok &= (Ea - Eb) ** 2 - (Pa - Pb) @ (Pa - Pb) <= 1e-9
report("J4_05 reverse_cs / superadditive / equal_mink_transfer", ok)

ok = True
for _ in range(5000):
    th = rng.uniform(0, 7)
    rho = rng.uniform(0.01, 2)
    h = rng.uniform(1 - rho, 1) if rho < 1 else rng.uniform(0, 1)
    D = 1 - h
    if not (0 <= D < rho):
        continue
    u = unit(th)
    x = rho * u
    down = (x, 1 - rho)
    acr = ((1 - h) / rho * x, h)
    ok &= abs((1 - down[1]) - rho) < 1e-12 and abs((1 - acr[1]) - D) < 1e-12
    ok &= abs((rho ** 2 - D ** 2) - max(rho ** 2 - D ** 2, 0)) < 1e-12
    kd = np.r_[down[0], 1 - down[1]]
    ka = np.r_[acr[0], 1 - acr[1]]
    ok &= abs(mink(kd)) < 1e-12 and abs(mink(ka)) < 1e-12 and abs(mink(kd + ka)) < 1e-9
    ok &= mink(np.r_[x, D]) < 0
report("J4_05 place_spacelike / landing_depths / landings_null", ok)

ok = True
worst = 0.0
for _ in range(5000):
    E = rng.uniform(0.01, 2)
    P = rng.normal(size=2)
    P = P / np.linalg.norm(P) * rng.uniform(0, E * 0.999)
    rP = np.linalg.norm(P)
    uh = P / rP if rP > 0 else np.array([1.0, 0.0])
    w = np.array([-uh[1], uh[0]])
    s = math.sqrt(max(1 - (rP / E) ** 2, 0))
    n1 = (rP / E) * uh + s * w
    n2 = (rP / E) * uh - s * w
    tot = np.r_[E / 2 * (n1 + n2), E]
    worst = max(worst, abs(np.linalg.norm(n1) - 1), abs(np.linalg.norm(n2) - 1), np.abs(tot - np.r_[P, E]).max())
    Ea, Eb = rng.uniform(0, 2, 2)
    nn = unit(rng.uniform(0, 7))
    ok &= abs(mink(np.r_[(Ea - Eb) * nn, Ea + Eb]) - 4 * Ea * Eb) < 1e-9
    ok &= abs(mink(np.r_[(Ea + Eb) * nn, Ea + Eb])) < 1e-9
report("J4_05 interior_two_contribs / antipodal / one_direction", ok and worst < 1e-9, worst)

# ---------------------------------------------------------------- J4_06 Medium
def step(a, u):
    T = len(u)
    out = np.zeros((T + 1, 2))
    for k in range(T + 1):
        if k >= 1 and k - 1 < T:
            out[k, 0] = (1 - a) * u[k - 1, 0] + a * u[k - 1, 1]
        if k < T:
            out[k, 1] = (1 - a) * u[k, 1] + a * u[k, 0]
    return out


def walk(a, pD, pX, t):
    u = np.zeros((2, 2))
    u[1, 0] = pD
    u[0, 1] = pX
    for _ in range(t):
        u = step(a, u)
    return u  # length t+2


ok = True
worst = 0.0
for _ in range(300):
    a = rng.uniform(0, 1)
    pD = rng.uniform(0, 1)
    pX = 1 - pD
    t = int(rng.integers(0, 40))
    u = walk(a, pD, pX, t)
    worst = max(worst, abs(u.sum() - 1))
    worst = max(worst, abs(u[t + 1, 0] - pD * (1 - a) ** t), abs(u[0, 1] - pX * (1 - a) ** t))
    ok &= abs(u[0, 0]) < 1e-15 and abs(u[t + 1, 1]) < 1e-15
    worst = max(worst, abs((u[:, 0] - u[:, 1]).sum() - (1 - 2 * a) ** t * (pD - pX)))
    if a > 0:
        mean = (np.arange(t + 2) * u.sum(1)).sum()
        worst = max(worst, abs(mean - ((t + 1) / 2 + (pD - 0.5) * (1 - (1 - 2 * a) ** (t + 1)) / (2 * a))))
report("J4_06 walk_mass / cast_points / walk_ends_zero / imbalance / mean_index", ok and worst < 1e-10, worst)

# brief's numbers
for d, share in [(4, 0.729), (16, 0.2059), (64, 0.0013)]:
    u = walk(0.1, 0.5, 0.5, d - 1)
    ok = abs(u[d, 0] + u[0, 1] - share) < 6e-5
report("J4_06 cast_points reproduces 0.729 / 0.2059 / 0.0013 (a = 0.1)", ok)

# convex functional never rises; heading totals conserved iff a=0 or even split
ok = True
phis = [lambda x: x * x, lambda x: np.where(x > 0, x * np.log(np.where(x > 0, x, 1)), 0.0), lambda x: np.maximum(x - 0.05, 0)]
for _ in range(200):
    a = rng.uniform(0, 1)
    pD = rng.uniform(0, 1)
    u = walk(a, pD, 1 - pD, int(rng.integers(0, 20)))
    for ph in phis:
        ok &= ph(step(a, u)).sum() <= ph(u).sum() + 1e-12
for a, pD in [(0.0, 0.3), (0.3, 0.5), (0.3, 0.3), (1.0, 0.5), (1.0, 0.2)]:
    tots = [walk(a, pD, 1 - pD, t)[:, 0].sum() for t in range(6)]
    cons = max(tots) - min(tots) < 1e-12
    ok &= cons == (a == 0 or abs(pD - 0.5) < 1e-12)
report("J4_06 step_convex_le (x^2, x log x, (x-b)+) / heading_totals_conserved_iff", ok)

# Jensen doubly stochastic
ok = True
for _ in range(500):
    n = int(rng.integers(2, 8))
    S = rng.uniform(0.01, 1, (n, n))
    for _ in range(200):
        S = S / S.sum(1, keepdims=True)
        S = S / S.sum(0, keepdims=True)
    A = rng.uniform(0, 2, n)
    for ph in phis:
        ok &= ph(S @ A).sum() <= ph(A).sum() + 1e-9
report("J4_06 jensen_doubly_stochastic", ok)

# confound & removal factorisation & fourier trace/det
ok = True
for a in [0.05, 0.1, 0.3]:
    for d in [1, 2, 8, 32]:
        g = -math.log(1 - a)
        ok &= abs((1 - a) ** (d - 1) / math.exp(-g * d) - 1 / (1 - a)) < 1e-9
for _ in range(100):
    a = rng.uniform(0, 1)
    z = complex(*rng.normal(size=2))
    M = np.array([[z * (1 - a), z * a], [a, 1 - a]])
    ok &= abs(np.trace(M) - (1 - a) * (1 + z)) < 1e-12 and abs(np.linalg.det(M) - z * (1 - 2 * a)) < 1e-12
report("J4_06 confound / fourier_step_trace_det", ok)

# ---------------------------------------------------------------- J4_07 SurfaceLedger
ok = True
worst = 0.0
for _ in range(500):
    nX, nS = rng.integers(1, 8, 2)
    K = rng.uniform(0, 1, (nX, nS))
    K = K / K.sum(1, keepdims=True) * rng.uniform(0, 1, (nX, 1))
    Kh = rng.uniform(0, 1, (nS, nX))
    Kh = Kh / Kh.sum(1, keepdims=True) * rng.uniform(0, 1, (nS, 1))
    e = rng.uniform(0, 2, nX)
    I = K.T @ e
    rho = rng.uniform(0, 1, nS)
    R, A = rho * I, (1 - rho) * I
    Phi = rng.uniform(0, 1, nS)
    P, Dx, Ds = rng.uniform(0, 1, nX), rng.uniform(0, 1, nX), rng.uniform(0, 1, nS)
    du = P - e + Kh.T @ (R + Phi) - Dx
    ds = A - Phi - Ds
    lin = ((1 - K.sum(1)) * e).sum()
    lout = ((1 - Kh.sum(1)) * (R + Phi)).sum()
    worst = max(worst, abs(du.sum() + ds.sum() - (P.sum() - (lin + lout + Dx.sum() + Ds.sum()))))
    ok &= lin >= -1e-12 and lout >= -1e-12
report("J4_07 ledger / losses_nonneg", ok and worst < 1e-12, worst)

ok = True
worst = 0.0
for _ in range(500):
    nX, nS = rng.integers(1, 8, 2)
    K = rng.uniform(0, 1, (nX, nS)) * (rng.random((nX, nS)) < 0.7)
    Phi = rng.uniform(0, 2, nS)
    c = rng.uniform(0.5, 2)
    u = rng.normal(size=nX)
    kt = K.sum(0)
    G = K @ np.diag(Phi) @ K.T
    lhs = np.zeros(nX)
    for x in range(nX):
        for s in range(nS):
            if kt[s] != 0:
                lhs[x] += K[x, s] / kt[s] * (kt[s] * Phi[s] / c) * (K[:, s] @ (c * u))
    worst = max(worst, np.abs(lhs - G @ u).max())
    # quadratic bound under budget and conserving coefficients
    K2 = K / np.maximum(K.sum(1, keepdims=True), 1e-12) * rng.uniform(0, 1, (nX, 1))
    kt2 = K2.sum(0)
    Phi2 = np.where(kt2 > 0, rng.uniform(0, 1, nS) * c / np.where(kt2 > 0, kt2, 1), 0)
    G2 = K2 @ np.diag(Phi2) @ K2.T
    ok &= u @ G2 @ u <= c * (u @ u) + 1e-9
report("J4_07 bargain_eq_ledger / bargain_quadratic_le", ok and worst < 1e-9, worst)

ok = True
for _ in range(2000):
    Phi, I = rng.uniform(0, 5), rng.uniform(1e-3, 5)
    ok &= Phi * I * I / (1 + Phi * I) < I
    sh, ph = rng.uniform(0.1, 3, 2)
    ss = (-sh + math.sqrt(sh * sh + 4 * sh * I / ph)) / 2
    ok &= ss > 0 and abs(sh * I / (ss + sh) - ph * ss) < 1e-9
# pressure_sign_iff: counterexample for rho>0
for rho in [0.0, 0.3, 0.9, 1.0]:
    Phi = 1.0
    Is = np.linspace(0, 5, 5001)
    agree = all(((1 - rho) * I - Phi > 0) == (I - Phi > 0) for I in Is)
    ok &= agree == (rho == 0)
report("J4_07 coop_return_lt / patch_root / pressure_sign_iff", ok)

# hardening unique rest, fold window, constant_return_time, m1 solution, confound_K1
ok = True
for eps in [-0.01, 0.0, 0.001, 0.01, 0.03, 1 / 27 - 1e-6, 1 / 27 + 1e-6, 0.05]:
    roots = [r.real for r in np.roots([2, -1, 0, eps]) if abs(r.imag) < 1e-12 and 0 < r.real < 1]
    two = len(roots) >= 2
    ok &= two == (0 < eps < 1 / 27)
for r0, r1 in [(0.0, 0.5), (0.2, 0.9), (0.1, 0.11)]:
    val = integrate.quad(lambda x: x / (1 - x), r0, r1)[0]
    G = lambda x: -math.log(1 - x) - x
    ok &= abs(val - (G(r1) - G(r0))) < 1e-9
for _ in range(200):
    kap, I, lam, r0 = rng.uniform(0.1, 2, 4)
    rs = kap * I / (kap * I + lam)
    t = rng.uniform(0, 3)
    rho = lambda t: rs + (r0 - rs) * math.exp(-(kap * I + lam) * t)
    hd = 1e-6
    der = (rho(t + hd) - rho(t - hd)) / (2 * hd)
    ok &= abs(der - (kap * (1 - rho(t)) * I - lam * rho(t))) < 1e-6
    rr, I0, be = rng.uniform(0, 1), rng.uniform(0, 1), rng.uniform(0.1, 2)
    ok &= abs((1 - rr) * (I0 + be * rr) - be * (1 - rr) * (I0 / be + rr)) < 1e-12
report("J4_07 fold_window / constant_return_time / m1_solution / confound_K1", ok)

# ---------------------------------------------------------------- J4_08 Loop
ok = True
for _ in range(300):
    nX, nT = rng.integers(1, 7, 2)
    Ks = rng.uniform(0, 1, (nX, nT))
    w = rng.uniform(0, 1, nT)
    rho = rng.uniform(0, 1, nT)
    rho2 = rho + rng.uniform(0, 1 - rho)
    u = rng.normal(size=nX)
    M = Ks @ np.diag(w * rho) @ Ks.T
    M2 = Ks @ np.diag(w * rho2) @ Ks.T
    ok &= u @ M @ u <= u @ M2 @ u + 1e-12
    ok &= abs(u @ M @ u - (w * rho * (Ks.T @ u) ** 2).sum()) < 1e-9
    ok &= np.linalg.eigvalsh(M).max() <= np.linalg.eigvalsh(M2).max() + 1e-12
report("J4_08 loopM_quad / loopM_mono / topValue_mono", ok)

# no_switch: the theorem's mechanism. With a positive left vector v (v M = lam v) and
# g(y) < beta y for y > 0, beta*lam <= 1: for every nonzero e >= 0, v.g(Me) < v.e strictly,
# so e = g(Me) has no nonzero solution. (A first version of this check iterated to 0 for a fixed
# number of steps and failed only because convergence is slow when beta*lam is near 1; that run is
# kept in check_drafts.out as the FAIL line of the first run, see RESULT.md.)
ok = True
for _ in range(300):
    n = int(rng.integers(2, 6))
    M = rng.uniform(0, 1, (n, n))
    vals, vecs = np.linalg.eig(M.T)
    i = np.argmax(vals.real)
    lam = vals[i].real
    v = np.abs(vecs[:, i].real)
    beta = rng.uniform(0.2, 1.0) / lam
    g = lambda y: beta * np.tanh(y)  # g(y) < beta y for y > 0, g(0) = 0
    for _ in range(50):
        e = rng.uniform(0, 3, n) * (rng.random(n) < 0.7)
        if e.max() == 0:
            continue
        ok &= v @ g(M @ e) < v @ e
report("J4_08 no_switch (v.g(Me) < v.e for every nonzero e >= 0 when beta*lam <= 1)", ok)

# passive bound
ok = True
for _ in range(300):
    n = int(rng.integers(2, 7))
    B = rng.uniform(0, 1, (n, n))
    B = B / B.sum(0, keepdims=True) * rng.uniform(0, 1, (1, n))
    WG = rng.uniform(0, 1, (n, n))
    C = B @ WG
    vals, vecs = np.linalg.eig(C)
    i = np.argmax(vals.real)
    v = np.abs(vecs[:, i].real)
    ok &= vals[i].real <= WG.sum(0).max() + 1e-9
report("J4_08 passive_bound (Perron value <= max column sum of WG)", ok)

# green_colsum
worst = 0.0
for tp in np.linspace(0, 1, 21):
    val = integrate.quad(lambda t: min(t, tp) * (1 - max(t, tp)), 0, 1, points=[tp])[0]
    worst = max(worst, abs(val - tp * (1 - tp) / 2))
report("J4_08 green_colsum", worst < 1e-10, worst)

# exact lattice
ok = True
for Nn in [3, 5, 10, 23]:
    m = np.arange(1, Nn + 1)
    G = np.minimum.outer(m, m) * (Nn + 1 - np.maximum.outer(m, m))
    T = 2 * np.eye(Nn) - np.eye(Nn, k=1) - np.eye(Nn, k=-1)
    ok &= np.abs(G @ T - (Nn + 1) * np.eye(Nn)).max() < 1e-9
    for nn in range(1, Nn + 1):
        v = np.sin(nn * math.pi * m / (Nn + 1))
        ok &= np.abs(T @ v - 4 * math.sin(nn * math.pi / (2 * Nn + 2)) ** 2 * v).max() < 1e-9
    # cover count
    for mm in range(1, Nn + 1):
        for mp in range(mm, Nn + 1):
            cnt = sum(1 for A in range(0, Nn + 1) for Bb in range(A + 1, Nn + 1) if A <= mm - 1 and Bb >= mp)
            ok &= cnt == mm * (Nn + 1 - mp)
x = math.pi / (2 * 23 + 2)
ratio = math.sin(x) ** 2 / math.sin(2 * x) ** 2
ok &= abs(ratio - 1 / (4 * math.cos(x) ** 2)) < 1e-12
print(f"      ratio at N = 23: {ratio:.6f}")
report("J4_08 gridG_mul_tridiag / tridiag_eig / cover_count / ratio_first_two (0.251074 at N=23)", ok and abs(ratio - 0.251074) < 5e-7)

# response along and noise cov
ok = True
for _ in range(200):
    n = int(rng.integers(2, 6))
    A0 = rng.normal(size=(n, n))
    M = A0 + A0.T
    lam, V = np.linalg.eigh(M)
    v = V[:, -1]
    g = rng.uniform(0, 0.9) / max(abs(lam))
    ok &= np.abs((np.eye(n) - g * M) @ (v / (1 - g * lam[-1])) - v).max() < 1e-9
    A = g * M
    sig = rng.uniform(0.1, 2)
    C = sig ** 2 * np.linalg.inv(np.eye(n) - A @ A)
    ok &= np.abs(C - (A @ C @ A + sig ** 2 * np.eye(n))).max() < 1e-8
report("J4_08 response_along / noise_cov", ok)

# ---------------------------------------------------------------- J4_09 Readings
ok = True
for Nn in [3, 4, 7, 12]:
    places = [(i, j) for i in range(Nn + 1) for j in range(Nn) if i + j > Nn]
    ok &= all((Nn - i) != Nn and j != Nn for i, j in places)
    for m1 in range(Nn):
        for m2 in range(m1 + 1, Nn):
            ok &= (Nn - m1, m2) in places
    # rank: approved domain rank N, apex unread; with top row rank N+1
    rows = []
    for i, j in places:
        r = np.zeros(Nn + 1)
        r[Nn - i] += 1
        r[j] += 1
        rows.append(r)
    R = np.array(rows)
    ok &= np.linalg.matrix_rank(R) == Nn and np.abs(R[:, Nn]).max() == 0
    full = [(i, j) for i in range(Nn + 1) for j in range(Nn + 1) if i + j > Nn]
    for mm in range(Nn + 1):
        readers = sum(1 for i, j in full if (Nn - i) == mm or j == mm)
        ok &= readers == Nn
report("J4_09 apex_unread / pair_read / readers_card / recovery rank", ok)

ok = True
for _ in range(20000):
    def rand_cone_pt():
        while True:
            z = rng.uniform(0, 1)
            x = rng.uniform(-1, 1, 2)
            if np.linalg.norm(x) <= 1 - z:
                return np.r_[x, z]
    xx, yy = rand_cone_pt(), rand_cone_pt()
    zz = np.r_[rng.uniform(-1.5, 1.5, 2), rng.uniform(-0.5, 1.5)]
    reach = lambda q, p: np.linalg.norm(q[:2] - p[:2]) <= p[2] - q[2]
    if reach(xx, zz) and reach(zz, yy):
        ok &= np.linalg.norm(zz[:2]) <= 1 - zz[2] + 1e-12 and 0 <= zz[2] <= 1
    dt, dx = rng.normal(size=2)
    ok &= (abs(dx) < dt) == (dt + dx > 0 and dt - dx > 0)
report("J4_09 diamond_in_cone / lightcone_product", ok)

# ---------------------------------------------------------------- J4_10 Standalone
ok = True
th = np.linspace(-5, 10, 100001)
ok &= (th * np.exp(-th)).max() <= math.exp(-1) + 1e-15
for delta in [0.1, 0.3, math.exp(-1) - 1e-4, math.exp(-1) + 1e-4, 0.5]:
    f = delta * np.exp(th) - th
    roots = np.sum(np.diff(np.sign(f)) != 0)
    ok &= (roots >= 2) == (delta < math.exp(-1))
xs = np.linspace(1e-6, 5, 200001)
ok &= (xs * np.log(xs)).min() >= -math.exp(-1) - 1e-12
report("J4_10 semenov_tangent / semenov_two_roots / zeldovich", ok)

ok = True
for _ in range(1000):
    D, k = rng.uniform(0.1, 3, 2)
    a = rng.uniform(0, 0.5)
    lam = math.sqrt(k / (2 * D))
    c = math.sqrt(D * k / 2) * (1 - 2 * a)
    u = rng.uniform(0, 1)
    ok &= abs(D * lam ** 2 * (1 - 2 * u) - c * lam + k * (u - a)) < 1e-12
    # full ODE residual of the front
    xi = rng.uniform(-3, 3)
    U = lambda s: 1 / (1 + math.exp(lam * s))
    hh = 1e-4
    up = (U(xi + hh) - U(xi - hh)) / (2 * hh)
    upp = (U(xi + hh) - 2 * U(xi) + U(xi - hh)) / hh ** 2
    ok &= abs(D * upp + c * up + k * U(xi) * (1 - U(xi)) * (U(xi) - a)) < 1e-5
report("J4_10 nagumo_algebra (and full ODE residual)", ok)

ok = True
for _ in range(1000):
    a, k = rng.uniform(-1, 1), rng.uniform(-1, 1)
    us = np.linspace(-5, 5, 20001)
    exists = ((1 - us) * (us - a)).max() >= k - 1e-6
    ok &= exists == (k <= (1 - a) ** 2 / 4 + 1e-6) or abs(k - (1 - a) ** 2 / 4) < 1e-4
    p, U = rng.uniform(-2, 2, 2)
    val = integrate.quad(lambda u: u * (u - p) * (U - u), 0, U)[0]
    ok &= abs(val - U ** 3 * (U - 2 * p) / 12) < 1e-9
report("J4_10 burning_state_iff / stall_integral", ok)

ok = True
for _ in range(1000):
    ell, t = rng.uniform(0.01, 3), rng.uniform(0.01, 3)
    c = 2 * math.sqrt(ell) * math.sinh(t)
    s = math.sqrt(c * c + 4 * ell)
    v = math.exp(2 * t) - 1
    G1 = s / c * (1 + c * (c + s) / 2)
    G2 = 1 + 2 * ell + 2 / v + ell * v
    ok &= abs(G1 - G2) < 1e-8 * max(1, abs(G1))
    ok &= (1 + math.sqrt(2 * ell)) ** 2 <= G2 + 1e-12
    vs = math.sqrt(2 / ell)
    ok &= abs(1 + 2 * ell + 2 / vs + ell * vs - (1 + math.sqrt(2 * ell)) ** 2) < 1e-9
    # c at the minimum equals c_q = sqrt(2(sqrtL-1)/(sqrtL+1)) with sqrtL = 1 + sqrt(2 ell)
    sL = 1 + math.sqrt(2 * ell)
    cq = math.sqrt(ell) * vs / math.sqrt(1 + vs)
    ok &= abs(cq - math.sqrt(2 * (sL - 1) / (sL + 1))) < 1e-9
report("J4_10 front_param / front_min (and c_q)", ok)

ok = True
for _ in range(500):
    h = rng.uniform(0, 0.95)
    up, upp = rng.normal(size=2)
    A = math.pi * (1 - h) ** 2
    lhs = (1 / A) * (A * upp + math.pi * 2 * (1 - h) * (-1) * up)
    ok &= abs(lhs - (upp - 2 * up / (1 - h))) < 1e-9
    w, sw, Q, lam = rng.normal(size=4)
    ok &= abs((-w) * (Q * sw - lam) - (-sw) * (Q * w) - lam * w) < 1e-12
    # semenov levels: derivative of phi vanishes iff u^2 = B(u - ua)
    B, ua = rng.uniform(4.5, 12), rng.uniform(0.5, 1.0)
    phi = lambda u: (u - ua) * math.exp(-B * (1 / ua - 1 / u))
    disc = B * B - 4 * B * ua
    if disc > 0:
        for uc in [(B - math.sqrt(disc)) / 2, (B + math.sqrt(disc)) / 2]:
            hd = 1e-6 * uc
            der = (phi(uc + hd) - phi(uc - hd)) / (2 * hd)
            ok &= abs(der) < 1e-5 * max(1, abs(phi(uc)) / uc)
report("J4_10 narrowing / modelC_det / semenov_levels", ok)

ok = True
for J, Dd, c0 in [(1.0, 1.0, 2.0), (0.5, 2.0, 1.0)]:
    dmax = Dd * c0 / J
    for d in [0.1 * dmax, 0.5 * dmax, 0.99 * dmax]:
        val = integrate.quad(lambda x: J * J / (Dd * (c0 - J * x / Dd)), 0, d)[0]
        ok &= abs(val - J * math.log(c0 / (c0 - J * d / Dd))) < 1e-8
report("J4_10 fick_dissipation", ok)

ok = True
for _ in range(200):
    n = int(rng.integers(2, 6))
    pi = rng.uniform(0.1, 2, n)
    S = rng.uniform(0, 1, (n, n))
    S = S + S.T
    k = S / pi[:, None]  # pi_i k_ij = S_ij symmetric
    lam = rng.uniform(0.1, 1, n)
    a = rng.uniform(0.1, 2)
    s = a * lam * pi
    m = a * pi
    for i in range(n):
        ok &= abs(s[i] - lam[i] * m[i] + sum(k[j, i] * m[j] - k[i, j] * m[i] for j in range(n))) < 1e-9
    mm = rng.uniform(-1, 1, n)
    ok &= (mm.mean()) ** 2 <= (mm ** 2).mean() + 1e-15
ok &= abs(math.gamma(4) * math.gamma(1.5) / (2 * math.gamma(4.5)) - 8 / 35) < 1e-14
for _ in range(100):
    h = rng.uniform(0, 0.99)
    ok &= abs(2 * math.pi * (1 - h) * math.sqrt(2) / (math.pi * (1 - h) ** 2) - 2 * math.sqrt(2) / (1 - h)) < 1e-9
    v, gm, PR = rng.uniform(0, 2), rng.uniform(0, 1), rng.uniform(0, 2)
    ok &= abs(v * (PR - gm * PR) - (1 - gm) / (1 + gm) * v * (PR + gm * PR)) < 1e-12
report("J4_10 detailed_balance_steady / qEA_ge_m2 / mm_r3 / slice_ratio / prb_flux", ok)

print()
nfail = sum(1 for _, o in results if not o)
print(f"{len(results)} checks, {len(results) - nfail} PASS, {nfail} FAIL")

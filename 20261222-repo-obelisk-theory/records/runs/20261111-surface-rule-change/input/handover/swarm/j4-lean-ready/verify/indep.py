"""Independent checks for j4-lean-ready (verifier-written, 2026-11-11).
Written from the draft statements, not from check_drafts.py; different methods where possible
(Monte Carlo, direct eigen-decomposition of the place-level matrix, root counting, quadrature,
optimisation). Run:
cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python indep.py
"""
import math, glob, re, csv, collections
import numpy as np
from scipy import integrate, optimize, special

rng = np.random.default_rng(7)
out = []
def rep(name, ok, extra=""):
    out.append(f"{'PASS' if ok else 'FAIL'}  {name}  {extra}")

# 1. Cast-point shares of the two-cast walk, a = 0.1, by Monte Carlo of single walkers.
a = 0.1
for d, target in [(4, 0.729), (16, 0.2059), (64, 0.0013)]:
    n = 2_000_000
    # first step: no switch; each of the remaining d-1 steps: switch with chance a
    switches = rng.binomial(d - 1, a, size=n)
    share = np.mean(switches == 0)
    exact = (1 - a) ** (d - 1)
    se = math.sqrt(exact * (1 - exact) / n)
    rep(f"walk cast share d={d}", abs(share - exact) < 5 * se + 1e-12 and abs(exact - target) < 5e-5,
        f"MC={share:.5f} exact={exact:.5f} brief={target}")

# 1b. The same by explicit per-walker simulation of headings and position (checks the lands-in-strip
# and conservation claims on the walker level), d = 16.
d = 16; n = 200_000
head = rng.integers(0, 2, size=n)  # 1 = down, 0 = across, even split
idx = np.zeros(n, dtype=int)
idx += head  # first step
for _ in range(d - 1):
    sw = rng.random(n) < a
    head = np.where(sw, 1 - head, head)
    idx += head
rep("walk lands in strip [0,d]", idx.min() >= 0 and idx.max() <= d, f"min={idx.min()} max={idx.max()}")
mean_mc = idx.mean()
pD = 0.5; t = d - 1
mean_formula = (t + 1) / 2 + (pD - 0.5) * (1 - (1 - 2 * a) ** (t + 1)) / (2 * a)
rep("mean_index (pD = 1/2)", abs(mean_mc - mean_formula) < 0.02, f"MC={mean_mc:.4f} formula={mean_formula:.4f}")
head = (rng.random(n) < 0.8).astype(int); idx = head.copy()
for _ in range(d - 1):
    sw = rng.random(n) < a
    head = np.where(sw, 1 - head, head); idx += head
pD = 0.8
mean_formula = (t + 1) / 2 + (pD - 0.5) * (1 - (1 - 2 * a) ** (t + 1)) / (2 * a)
rep("mean_index (pD = 0.8)", abs(idx.mean() - mean_formula) < 0.02, f"MC={idx.mean():.4f} formula={mean_formula:.4f}")

# 2. p06 ratio: eigenvalues of the 276 x 276 place-level overlap matrix M = Ks Ks^T, N = 23.
N = 23
places = [(A, B) for A in range(N + 1) for B in range(N + 1) if A < B]
Ks = np.zeros((len(places), N))
for p, (A, B) in enumerate(places):
    Ks[p, A:B] = 1.0  # covers bins A+1..B (0-based columns A..B-1)
M = Ks @ Ks.T
ev = np.sort(np.linalg.eigvalsh(M))[::-1]
rep("276 places", len(places) == 276, str(len(places)))
rep("ratio second/first top value (place-level eigen)", abs(ev[1] / ev[0] - 0.251074) < 5e-7, f"{ev[1]/ev[0]:.6f}")
G = Ks.T @ Ks
m = np.arange(1, N + 1)
Gf = np.minimum.outer(m, m) * (N + 1 - np.maximum.outer(m, m))
T = 2 * np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1)
rep("G = min(N+1-max) and G T = (N+1) I", np.array_equal(G, Gf) and np.allclose(Gf @ T, (N + 1) * np.eye(N)))

# 3. bargain_quadratic_le: degenerate case S empty, c < 0 (the statement as written).
nX = 3; u = np.array([1.0, 0.0, 0.0]); c = -1.0
Gempty = np.zeros((nX, nX))  # every bargainG entry is an empty sum
lhs = u @ Gempty @ u; rhs = c * np.sum(u ** 2)
rep("bargain_quadratic_le with S empty, c=-1 (expect the stated inequality to FAIL)", not (lhs <= rhs),
    f"lhs={lhs} rhs={rhs}")
# and nondegenerate random instances: inequality holds, top eigenvalue <= c
worst = -1e9
for _ in range(2000):
    nX, nS = rng.integers(1, 7), rng.integers(1, 7)
    K = rng.random((nX, nS)); K /= np.maximum(K.sum(1, keepdims=True), 1) * rng.uniform(1, 2)
    kt = K.sum(0); c = rng.uniform(0.1, 3)
    Phi = rng.random(nS) * c / np.maximum(kt, 1e-12)
    Gm = (K * Phi) @ K.T
    worst = max(worst, np.max(np.linalg.eigvalsh(Gm)) - c)
rep("bargain top eigenvalue <= c (random, S nonempty)", worst <= 1e-12, f"max(lam-c)={worst:.3e}")

# 4. fold_window by polynomial root counting.
ok = True
for eps in np.linspace(-0.1, 0.1, 4001):
    rts = np.roots([2, -1, 0, eps]); rr = rts[np.abs(rts.imag) < 1e-9].real
    n01 = np.sum((rr > 1e-12) & (rr < 1 - 1e-12))
    lhs = n01 >= 2 and len(set(np.round(rr[(rr > 0) & (rr < 1)], 9))) >= 2
    rhs = 0 < eps < 1 / 27
    if abs(eps - 1 / 27) < 1e-4 or abs(eps) < 1e-4:
        continue
    ok &= (lhs == rhs)
rep("fold_window (root count over eps grid)", ok)

# 5. semenov_two_roots / two_zeros_iff by sign-change counting on a fine grid.
ok = True
for dl in np.linspace(0.01, 0.6, 300):
    th = np.linspace(-5, 30, 700001); f = dl * np.exp(th) - th
    nroot = np.sum(np.sign(f[1:]) != np.sign(f[:-1]))
    if abs(dl - math.exp(-1)) < 2e-3: continue
    ok &= ((nroot == 2) == (dl < math.exp(-1)))
rep("semenov_two_roots (sign changes)", ok)
ok = True
for _ in range(200):
    dl = rng.uniform(0.05, 3); s = rng.uniform(-3, 3)
    if abs(s - (math.log(1 / dl) - 1)) < 1e-2: continue
    x = np.linspace(-40, 40, 400001); f = dl * np.exp(np.clip(x, -50, 50)) - x + s
    nroot = np.sum(np.sign(f[1:]) != np.sign(f[:-1]))
    ok &= ((nroot == 2) == (s < math.log(1 / dl) - 1))
rep("two_zeros_iff (sign changes)", ok)

# 6. mm_r3 by gamma functions and by Monte Carlo of a 2+1 causal diamond.
r3 = special.gamma(4) * special.gamma(1.5) / (2 * special.gamma(4.5))
n = 400_000
def diamond(n):
    # uniform in the 2+1 diamond between (0,0,0) and (T=1): |x| <= t and |x| <= 1 - t
    pts = []
    while sum(len(p) for p in pts) < n:
        t = rng.random(4 * n); x = rng.uniform(-0.5, 0.5, (4 * n, 2)); rho = np.linalg.norm(x, axis=1)
        keep = (rho <= t) & (rho <= 1 - t)
        pts.append(np.column_stack([t[keep], x[keep]]))
    return np.vstack(pts)[:n]
P = diamond(n); Q = diamond(n)
dt = Q[:, 0] - P[:, 0]; dx = np.linalg.norm(Q[:, 1:] - P[:, 1:], axis=1)
frac = np.mean(dx < np.abs(dt))
rep("mm_r3 = 8/35", abs(r3 - 8 / 35) < 1e-14 and abs(frac - 8 / 35) < 0.004, f"gamma={r3:.6f} MC={frac:.4f}")

# 7. surface_far by optimisation over the surface for random outside points.
worst = 1e9
for _ in range(400):
    h = rng.uniform(0, 1); r = rng.uniform(1 - h, 2); th = rng.uniform(0, 2 * math.pi)
    p = np.array([r * math.cos(th), r * math.sin(th), h]); dd = r + h - 1
    def f(z):
        t, ph = z; q = np.array([(1 - t) * math.cos(ph), (1 - t) * math.sin(ph), t])
        return np.sum((p - q) ** 2)
    best = min(optimize.minimize(f, [rng.uniform(0, 1), th + rng.normal(0, .5)],
                                 bounds=[(0, 1), (None, None)]).fun for _ in range(3))
    worst = min(worst, best - dd ** 2 / 2)
rep("surface_far (min over surface - d^2/2 >= 0)", worst >= -1e-7, f"worst margin={worst:.2e}")

# 8. no_switch by direct fixed-point search (random starts, iterate e <- g(Me)) when beta*lam < 1.
ok = True
for _ in range(200):
    n_ = rng.integers(2, 6); Mm = rng.random((n_, n_)); lam = np.max(np.abs(np.linalg.eigvals(Mm)))
    beta = rng.uniform(0.1, 0.95) / lam
    g = lambda y: np.tanh(beta * y)  # g(y) < beta y for y > 0
    e = rng.random(n_) * 10
    for _ in range(20000): e = g(Mm @ e)
    ok &= np.max(e) < 1e-6
rep("no_switch (only rest state when beta*lam<1; iteration)", ok)

# 9. readers_card and apex_unread by enumeration.
ok = True
for N_ in range(1, 12):
    for mm in range(N_ + 1):
        allp = [(i, j) for i in range(N_ + 1) for j in range(N_ + 1) if i + j > N_]
        readers = [p for p in allp if N_ - p[0] == mm or p[1] == mm]
        ok &= (len(readers) == N_)
    cells = [(i, j) for i in range(N_ + 1) for j in range(N_) if i + j > N_]
    ok &= all((N_ - i) != N_ and j != N_ for i, j in cells)
rep("readers_card (enumeration, top row kept) and apex_unread", ok)

# 10. quadrature checks.
ok = True
for _ in range(50):
    tp = rng.uniform(0, 1)
    v = integrate.quad(lambda t: min(t, tp) * (1 - max(t, tp)), 0, 1, points=[tp])[0]
    ok &= abs(v - tp * (1 - tp) / 2) < 1e-10
    p_, U = rng.normal(), rng.normal() * 2
    v = integrate.quad(lambda x: x * (x - p_) * (U - x), 0, U)[0]
    ok &= abs(v - U ** 3 * (U - 2 * p_) / 12) < 1e-9
    J, D, c0 = rng.uniform(.1, 2, 3); dmax = D * c0 / J; dd = rng.uniform(0, .99) * dmax
    v = integrate.quad(lambda x: J ** 2 / (D * (c0 - J * x / D)), 0, dd)[0]
    ok &= abs(v - J * math.log(c0 / (c0 - J * dd / D))) < 1e-8 * max(1, abs(v))
    r0 = rng.uniform(0, .9); r1 = rng.uniform(r0, .99)
    v = integrate.quad(lambda x: x / (1 - x), r0, r1)[0]
    ok &= abs(v - ((-math.log(1 - r1) - r1) - (-math.log(1 - r0) - r0))) < 1e-9
rep("green_colsum / stall_integral / fick_dissipation / constant_return_time (quad)", ok)

# 11. front_param, nagumo (ODE residual by finite differences), patch_root, hardening uniqueness.
ok = True
for _ in range(200):
    l = rng.uniform(.05, 3); t = rng.uniform(.05, 3)
    c = 2 * math.sqrt(l) * math.sinh(t); s = math.sqrt(c * c + 4 * l); v = math.exp(2 * t) - 1
    ok &= abs((s / c) * (1 + c * (c + s) / 2) - (1 + 2 * l + 2 / v + l * v)) < 1e-8 * (1 + 2 * l + 2 / v + l * v)
    ok &= (1 + math.sqrt(2 * l)) ** 2 <= 1 + 2 * l + 2 / v + l * v + 1e-12
rep("front_param / front_min", ok)
ok = True
for _ in range(50):
    D, k, a_ = rng.uniform(.2, 2), rng.uniform(.2, 2), rng.uniform(0, 1)
    lam = math.sqrt(k / (2 * D)); c = math.sqrt(D * k / 2) * (1 - 2 * a_)
    u = lambda x: 1 / (1 + math.exp(lam * x)); hh = 1e-4
    for x in np.linspace(-5, 5, 11):
        up = (u(x + hh) - u(x - hh)) / (2 * hh); upp = (u(x + hh) - 2 * u(x) + u(x - hh)) / hh ** 2
        res = D * upp + c * up + k * u(x) * (1 - u(x)) * (u(x) - a_)
        ok &= abs(res) < 1e-5
rep("nagumo front solves the ODE (finite differences)", ok)
ok = True
for _ in range(300):
    sh, ph, I = rng.uniform(.1, 3, 3)
    f = lambda s: sh * I / (s + sh) - ph * s
    root = optimize.brentq(f, 0, I * 10 / ph + 10)
    ok &= abs(root - (-sh + math.sqrt(sh ** 2 + 4 * sh * I / ph)) / 2) < 1e-9
    # hardening: r non-decreasing continuous in [0,1]
    k, lm = rng.uniform(.1, 3, 2); s0 = rng.uniform(0, 2); w = rng.uniform(.1, 5)
    r = lambda s: 1 / (1 + math.exp(-w * (s - s0)))
    ss = np.linspace(0, k * I / lm + 1, 200001); fs = k * (1 - np.array([r(x) for x in ss[::50]])) * I - lm * ss[::50]
    ok &= np.sum(np.sign(fs[1:]) != np.sign(fs[:-1])) == 1
rep("patch_root closed form / hardening_unique_rest (one root)", ok)

# 12. pressure_sign_iff witnesses, walk heading conservation iff, mirror_lawReg.
ok = True
for _ in range(2000):
    Phi = rng.uniform(.1, 3); rho = rng.choice([0.0, rng.uniform(0.05, 1), 1.0])
    Is = np.linspace(0, 10 * Phi, 4001)
    agree = np.all((((1 - rho) * Is - Phi) > 0) == ((Is - Phi) > 0))
    ok &= (agree == (rho == 0))
rep("pressure_sign_iff (grid search for a disagreeing I, rho >= 0.05 or 0)", ok)
# first run used rho down to 1e-3: the disagreement window (Phi, Phi/(1-rho)] has width Phi*rho/(1-rho),
# narrower than the grid step Phi/400, so the grid missed it (a grid artefact, recorded in VERIFY.md).
ok = True
for _ in range(2000):
    Phi = rng.uniform(.1, 3); rho = rng.uniform(1e-6, 0.05)
    Is = np.linspace(Phi, Phi / (1 - rho), 1001)[1:]
    ok &= np.any((((1 - rho) * Is - Phi) > 0) != ((Is - Phi) > 0))
rep("pressure_sign_iff small rho (grid inside (Phi, Phi/(1-rho)])", ok)
def walk_totals(a, pD, pX, T):
    # exact distribution via per-heading probability vectors, done by matrix powers on headings only
    tot = np.array([pD, pX]); res = [tot[0]]
    S = np.array([[1 - a, a], [a, 1 - a]])
    for _ in range(T): tot = S @ tot; res.append(tot[0])
    return np.array(res)
ok = True
for _ in range(300):
    a_ = rng.choice([0.0, rng.uniform(0, 1)]); pD = rng.uniform(0, 1); pX = rng.choice([pD, rng.uniform(0, 1)])
    dt_ = walk_totals(a_, pD, pX, 6); cons = np.allclose(dt_, dt_[0], atol=1e-13)
    ok &= (cons == (a_ == 0 or pD == pX))
rep("heading_totals_conserved_iff", ok)
ok = True
for _ in range(20000):
    x = rng.uniform(-1, 2, 2); mx = (1 - x[1], 1 - x[0])
    L = 0 <= x[0] <= 1 and 0 <= x[1] <= 1 and 1 <= x[0] + x[1]
    R = 0 <= mx[0] and 0 <= mx[1] and mx[0] + mx[1] <= 1 and mx[0] <= 1 and mx[1] <= 1
    ok &= (L == R)
rep("mirror_lawReg", ok)

# 13. receivers_area by Monte Carlo over the law region.
ok = True
for t in [0.1, 0.3, 0.5, 0.8]:
    n = 400_000; X = rng.uniform(0, 1, (n, 2))
    inlaw = X[:, 0] + X[:, 1] >= 1
    lit = inlaw & (X[:, 0] >= 1 - t) & (X[:, 1] >= t)
    ok &= abs(lit.mean() - t * (1 - t)) < 0.004
rep("receivers_area t(1-t) (MC)", ok)

# 14. catalogue and drafts counts, recomputed independently.
rows = list(csv.reader(open("../catalogue.tsv"), delimiter="\t"))[1:]
cnt = collections.Counter()
for r in rows:
    d = r[3]
    if d.startswith("ALREADY"): cnt["ALREADY-IN-LEAN"] += 1
    elif d.startswith("DRAFTED"): cnt["DRAFTED"] += 1
    else: cnt[d.strip()] += 1
out.append(f"INFO  catalogue: {len(rows)} rows {dict(cnt)}")
nth = nde = nso = nso_code = 0
for f in sorted(glob.glob("../drafts/*.lean")):
    lines = open(f).read().split("\n")
    nth += sum(1 for l in lines if l.split(" ")[0] in ("theorem", "lemma"))
    nde += sum(1 for l in lines if l.split(" ")[0] in ("def", "abbrev", "structure"))
    nso += sum(len(re.findall(r"\bsorry\b", l)) for l in lines)
    nso_code += sum(1 for l in lines if l.strip() == "sorry")
out.append(f"INFO  drafts: theorems {nth}, defs {nde}, sorry tokens {nso}, sorry proof lines {nso_code}")

print("\n".join(out))
print(f"\n{sum(o.startswith('PASS') for o in out)} PASS, {sum(o.startswith('FAIL') for o in out)} FAIL")

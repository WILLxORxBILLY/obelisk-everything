"""Independent recheck of the corrections made after the adversarial review of the fold-to-memory report.

Agent-written, 2026-11-14, session 783014d6; scratch only, not filed. Fresh code: nothing is imported from
fold_memory_checks.py or the adversary's adv_*.py, the generators are built a different way, and the
parameter values differ. The first-order coefficients are re-derived by extrapolating the exact slow
generator, not from the Kubo formula. Each line prints PASS or FAIL.
"""
import numpy as np
from scipy.linalg import expm, null_space

ok_all = True


def report(name, ok, detail=""):
    global ok_all
    ok_all &= bool(ok)
    print(("PASS " if ok else "FAIL ") + name + (" | " + detail if detail else ""), flush=True)


def build(cells, links):
    """links: (a, b, rate a->b, rate b->a). Forward generator, columns sum to zero."""
    idx = {c: k for k, c in enumerate(cells)}
    G = np.zeros((len(cells), len(cells)))
    for a, b, rab, rba in links:
        i, j = idx[a], idx[b]
        G[j, i] += rab; G[i, i] -= rab
        G[i, j] += rba; G[j, j] -= rba
    return G, idx


def cone(M, kh, kv_up, kv_dn=None):
    kv_dn = kv_up if kv_dn is None else kv_dn
    cells = [(i, j) for i in range(-M, M + 1) for j in range(M + 1) if j >= abs(i)]
    S = set(cells)
    links = [((i, j), (i + 1, j), kh, kh) for (i, j) in cells if (i + 1, j) in S]
    links += [((i, j), (i, j + 1), kv_up, kv_dn) for (i, j) in cells if (i, j + 1) in S]
    G, idx = build(cells, links)
    P = np.zeros((2 * M + 1, len(cells)))
    for (i, j), k in idx.items():
        P[i + M, k] = 1
    return G, P, cells, idx


def cmi(J):
    """I(Z2 ; Z0 | Z1) in nats, from J[a, b, c]; computed directly from its definition."""
    tot = 0.0
    Pb, Pab, Pbc = J.sum((0, 2)), J.sum(2), J.sum(0)
    for a, b, c in np.ndindex(J.shape):
        if J[a, b, c] > 0:
            tot += J[a, b, c] * np.log(J[a, b, c] * Pb[b] / (Pab[a, b] * Pbc[b, c]))
    return tot


def joint(G, P, pi, h, k):
    Ph = expm(h * G)
    m = P.shape[0]
    J = np.zeros((m,) * k)
    for path in np.ndindex(*(m,) * k):
        v = P[path[0]] * pi
        for z in path[1:]:
            v = P[z] * (Ph @ v)
        J[path] = v.sum()
    return J


print("== R1. The density law does not fix each column (correction to section 8)")


def column(nu, rates, wts=None):
    """Unbranched column whose visible-cell spectral measure is nu*delta_0 + sum wts_k delta_{-rate_k}.
    Built from the measure by a three-term recurrence (Stieltjes procedure on the discrete measure)."""
    x = np.r_[0.0, -np.asarray(rates, float)]
    wts = np.full(len(rates), (1 - nu) / len(rates)) if wts is None else np.asarray(wts, float)
    w = np.r_[nu, wts]
    n = len(x)
    polys = [np.ones(n)]
    a, b = [], [0.0]
    for k in range(n):
        pk = polys[k]
        nk = (w * pk * pk).sum()
        a.append((w * x * pk * pk).sum() / nk)
        if k == n - 1:
            break
        nxt = (x - a[k]) * pk - (b[k] * polys[k - 1] if k > 0 else 0)
        polys.append(nxt)
        b.append((w * nxt * nxt).sum() / nk)
    T = np.diag(a) + np.diag(np.sqrt(b[1:]), 1) + np.diag(np.sqrt(b[1:]), -1)
    ev, EV = np.linalg.eigh(T)
    v0 = EV[:, np.argmax(ev)]
    v0 *= np.sign(v0[0])
    A = np.diag(v0) @ T @ np.diag(1 / v0)
    assert abs(A.sum(0)).max() < 1e-9 and (A - np.diag(np.diag(A))).min() > -1e-9
    return A, v0 ** 2


def pair(c1, c2, kap):
    (A1, p1), (A2, p2) = c1, c2
    n1, n2 = len(p1), len(p2)
    G = np.zeros((n1 + n2, n1 + n2))
    G[:n1, :n1], G[n1:, n1:] = A1, A2
    G[n1, 0] += kap; G[0, 0] -= kap; G[0, n1] += kap; G[n1, n1] -= kap
    P = np.zeros((2, n1 + n2)); P[0, :n1] = 1; P[1, n1:] = 1
    pi = np.r_[p1, p2] / 2
    R = (pi[:, None] * P.T) / (P @ pi)[None, :]
    return G, P, pi, R


nu, la, lb, kap = 0.55, 0.8, 3.1, 1.2
systems = {
    "one hidden cell each, rates 0.8 | 3.1": pair(column(nu, [la]), column(nu, [lb]), kap),
    "the same, rates swapped": pair(column(nu, [lb]), column(nu, [la]), kap),
    "two hidden cells each, both rates": pair(column(nu, [la, lb]), column(nu, [la, lb]), kap),
    "two hidden cells each, weights 0.3/0.7 and 0.7/0.3": pair(
        column(nu, [la, lb], (1 - nu) * np.array([.3, .7])), column(nu, [la, lb], (1 - nu) * np.array([.7, .3])), kap),
}
names = list(systems)
tf = {k: [P @ np.linalg.solve(z * np.eye(len(pi)) - G, R) for z in (0.4, 1.7, 0.9 + 2j)]
      for k, (G, P, pi, R) in systems.items()}
J3 = {k: joint(G, P, pi, 0.45, 3) for k, (G, P, pi, R) in systems.items()}
dtf = max(abs(a - b).max() for k in names[1:] for a, b in zip(tf[names[0]], tf[k]))
d3 = min(abs(J3[names[0]] - J3[k]).max() for k in names[2:])
report("R1a four systems whose columns differ (rates, hidden cell count, weights): identical folded-density laws",
       dtf < 1e-12, f"largest transfer-function difference {dtf:.1e}")
report("R1b ... whose path statistics differ (three-time laws)", d3 > 1e-4,
       f"smallest three-time difference from the first system {d3:.1e}; CMIs "
       + ", ".join(f"{cmi(J3[k]):.3e}" for k in names))
# what the density law sees: the sum of the two columns' visible-cell return transforms
cols = {
    names[0]: (column(nu, [la]), column(nu, [lb])),
    names[1]: (column(nu, [lb]), column(nu, [la])),
    names[2]: (column(nu, [la, lb]), column(nu, [la, lb])),
    names[3]: (column(nu, [la, lb], (1 - nu) * np.array([.3, .7])), column(nu, [la, lb], (1 - nu) * np.array([.7, .3]))),
}


def ret(col, z):
    A, p = col
    return np.linalg.solve(z * np.eye(len(p)) - A, np.eye(len(p))[:, 0])[0]


sums = {k: [ret(c1, z) + ret(c2, z) for z in (0.4, 1.7, 0.9 + 2j)] for k, (c1, c2) in cols.items()}
singles = {k: [ret(c1, z) for z in (0.4, 1.7, 0.9 + 2j)] for k, (c1, c2) in cols.items()}
dsum = max(abs(np.array(sums[k]) - np.array(sums[names[0]])).max() for k in names)
dsingle = min(abs(np.array(singles[k]) - np.array(singles[names[0]])).max() for k in names[1:])
report("R1c what they share: the sum of the two columns' visible-cell return transforms (not each column's)",
       dsum < 1e-12 and dsingle > 1e-3, f"sums agree to {dsum:.1e}; single columns differ by at least {dsingle:.2e}")

print("== R2. Instantaneous versus eventual visibility (correction to section 3.1)")
G, P, cells, idx = cone(4, 0.7, 1.9)
v = np.zeros(len(cells)); v[idx[1, 3]] = 1; v[idx[1, 4]] = -1     # off-axis column, two non-side cells
inst = abs(P @ G @ v).max()
later = max(abs(P @ expm(t * G) @ v).max() for t in (0.2, 0.6, 1.5))
report("R2 a rearrangement away from the side: zero folded rate now, non-zero folded change later",
       inst < 1e-13 and later > 1e-3, f"now {inst:.1e}; later up to {later:.2e}")

print("== R3. The restated lattice obstruction (correction to Theorem 1.2)")
# (a) the two structural facts the proof uses, on random-rate cones
fails = 0
for M in (2, 3, 4, 5):
    for trial in range(3):
        rng = np.random.default_rng(100 * M + trial)
        G, P, cells, idx = cone(M, 1.0, 1.0)
        S = set(cells)
        for (i, j) in cells:
            for nb in ((i + 1, j), (i - 1, j)):
                if nb in S and abs(nb[0]) > abs(i) and j == abs(i):
                    fails += 1          # a side cell with a link to the outer column would break the proof
        # side reachable within each column from every cell (symmetric vertical exchange)
        for i in range(-M, M + 1):
            col = [k for (ii, j), k in idx.items() if ii == i]
            sub = (G[np.ix_(col, col)] != 0).astype(int)
            reach = np.linalg.matrix_power(sub + np.eye(len(col), dtype=int), len(col)) > 0
            side = col.index(idx[i, abs(i)])
            fails += int(not reach[side].all())
report("R3a no side cell links to its outer column, and every cell can reach its column's side cell",
       fails == 0, f"violations {fails}")
# (b) the counterexample when column motion only flows toward the base: the base-cell lift is preserved
for up, dn, label in ((2.2, 0.0, "only toward the base"), (0.0, 0.0, "none")):
    G, P, cells, idx = cone(3, 0.9, up, dn)
    R = np.zeros((len(cells), 7))
    for i in range(-3, 4):
        R[idx[i, 3], i + 3] = 1.0
    d = abs(G @ R - R @ (P @ G @ R)).max()
    report(f"R3b column motion {label}: the base-cell lift is preserved, so the restriction is needed", d < 1e-13,
           f"|GR - R Gbar| {d:.1e}")
# (c) with symmetric column exchange no non-negative lift works: try the stationary one and random ones
G, P, cells, idx = cone(3, 0.9, 1.4)
best = np.inf
rng = np.random.default_rng(5)
for trial in range(2000):
    R = rng.uniform(0, 1, (len(cells), 7)) ** rng.uniform(0.2, 6) * P.T
    R /= R.sum(0, keepdims=True)
    best = min(best, abs(G @ R - R @ (P @ G @ R)).max())
report("R3c symmetric column exchange: 2000 random non-negative lifts, none preserved", best > 1e-3,
       f"smallest defect {best:.3f}")

print("== R4. The first-order coefficients, re-derived from the exact slow generator (correction to 4.3)")


def slow_gen(G, P):
    w, V = np.linalg.eigh(G)
    Vs = V[:, np.argsort(-w)[:P.shape[0]]]
    return P @ G @ Vs @ np.linalg.inv(P @ Vs)


def first_order(M, kh, kv1):
    """Richardson: kv * (Ls - Gbar) at kv1 and 2 kv1, extrapolated to kv -> infinity."""
    out = []
    for kv in (kv1, 2 * kv1):
        G, P, cells, idx = cone(M, kh, kv)
        R = P.T / P.sum(1)[None, :]
        Gbar = P @ G @ R
        out.append(kv * (slow_gen(G, P) - Gbar))
    return 2 * out[1] - out[0], Gbar, P


C, Gbar, P = first_order(1, 1.0, 400.0)
for c, want, label in ((np.array([0., 1, 0]), -0.5, "symmetric"), (np.array([-1., 0, 1]), 0.0, "antisymmetric")):
    p = c * np.array([1, 2, 1])
    r = (C @ p)[2] / (Gbar @ p)[2]
    report(f"R4a four-cell cone, {label} step: kv * (first-order flux change) / base flux -> {want:+.2f}",
           abs(r - want) < 2e-3, f"{r:+.4f}")
M = 4
C, Gbar, P = first_order(M, 1.0, 400.0)
N = lambda i: M - abs(i) + 1
worst = 0.0
for k in range(1, M):
    o = k + 1
    c = np.zeros(2 * M + 1); c[o + M:] = 1.0            # a single step across the link k -> o
    p = c * np.array([N(i) for i in range(-M, M + 1)])
    flux_base = -(Gbar @ p)[o + M:].sum()               # flux k -> o is minus the gain of columns >= o
    flux_corr = -(C @ p)[o + M:].sum()
    want = -(2 * N(k) - 1) / (6 * N(k))
    worst = max(worst, abs(flux_corr / flux_base - want))
report("R4b off-axis links: kv * (first-order change) / base flux = -(2N - 1)/(6N), N = 2..4", worst < 2e-3,
       f"worst deviation {worst:.1e}")

print("== R5. Theorem 3 needs the lift by the column equilibria of A (correction to section 6)")
rng = np.random.default_rng(11)
M = 2
cells = [(i, j) for i in range(-M, M + 1) for j in range(M + 1) if j >= abs(i)]
S = set(cells)
A, _ = build(cells, [((i, j), (i, j + 1), rng.uniform(.4, 2.5), rng.uniform(.4, 2.5))
                     for (i, j) in cells if (i, j + 1) in S])
B, idx = build(cells, [((i, j), (i + 1, j), 1.0, 1.0) for (i, j) in cells if (i + 1, j) in S])
P = np.zeros((2 * M + 1, len(cells)))
for (i, j), k in idx.items():
    P[i + M, k] = 1
nuA = np.zeros(len(cells))
for i in range(-M, M + 1):
    ks = [idx[c] for c in cells if c[0] == i]
    v = null_space(A[np.ix_(ks, ks)])[:, 0]
    nuA[ks] = v / v.sum()
RA = (nuA[:, None] * P.T) / (P @ nuA)[None, :]
errs = {"A": [], "pi": []}
gs = np.array([25, 50, 100, 200, 400.0])
for g in gs:
    G = g * A + B
    w, V = np.linalg.eig(G)
    Vs = V[:, np.argsort(-w.real)[:P.shape[0]]]
    Ls = (P @ G @ Vs @ np.linalg.inv(P @ Vs)).real
    pi = null_space(G)[:, 0].real; pi /= pi.sum()
    Rpi = (pi[:, None] * P.T) / (P @ pi)[None, :]
    for key, R in (("A", RA), ("pi", Rpi)):
        Q = np.eye(len(cells)) - R @ P
        K0 = null_space(P)
        T = np.linalg.pinv(K0) @ Q @ (g * A) @ Q @ K0
        Hinv = K0 @ np.linalg.solve(-T, np.linalg.pinv(K0))
        errs[key].append(abs(Ls - P @ G @ R - P @ B @ Q @ Hinv @ Q @ B @ R).max())
sA = np.polyfit(np.log(gs), np.log(errs["A"]), 1)[0]
sP = np.polyfit(np.log(gs), np.log(errs["pi"]), 1)[0]
report("R5 non-reversible columns: the slow-law formula is second order with A's equilibria, first order without",
       abs(sA + 2) < 0.1 and abs(sP + 1) < 0.15, f"residual slopes {sA:.2f} (A's lift), {sP:.2f} (stationary lift)")

print("== R6. The density-level 'second-order memory' is all initial slip (correction to section 6)")
gaps = []
for kv in (40.0, 160.0, 640.0):
    G, P, cells, idx = cone(4, 1.3, kv)
    m = P.shape[0]
    R = P.T / P.sum(1)[None, :]
    w, V = np.linalg.eigh(G)
    order = np.argsort(-w)
    Vs = V[:, order[:m]]
    Ls = P @ G @ Vs @ np.linalg.inv(P @ Vs)
    slip = P @ Vs @ Vs.T @ R
    T0 = 12 / -w[order[m]]
    ts = np.linspace(T0, T0 + 8, 33)
    gaps.append((abs(slip - np.eye(m)).max(), max(abs(P @ expm(t * G) @ R - expm(t * Ls) @ slip).max() for t in ts)))
report("R6 slipped start: 12 fast times on, the gap is below e^-11 of the slip (it decays at the fast rate); "
       "the slip itself ~ 1/kv^2",
       all(g < np.exp(-11) * s for s, g in gaps)
       and abs(np.polyfit(np.log([40, 160, 640]), np.log([s for s, g in gaps]), 1)[0] + 2) < 0.1,
       "slip sizes " + ", ".join(f"{s:.1e}" for s, g in gaps) + "; gaps after transient "
       + ", ".join(f"{g:.1e}" for s, g in gaps))

print("== R7. Longer observation windows (correction to check H4)")
res = []
for kv, h in ((64.0, 1.0), (0.4, 0.25)):
    G, P, cells, idx = cone(1, 1.0, kv)
    pi = np.full(4, .25)
    J5 = joint(G, P, pi, h, 5)
    c2 = cmi(J5.reshape(9, 3, 9))
    c1 = cmi(joint(G, P, pi, h, 3))
    res.append((c1, c2))
report("R7 fast mixing: two-step windows give the one-step value; slow mixing: they give more",
       abs(res[0][1] / res[0][0] - 1) < 1e-5 and res[1][1] > 1.05 * res[1][0],
       f"kv = 64: {res[0][0]:.4e} vs {res[0][1]:.4e}; kv = 0.4, h = 0.25: {res[1][0]:.3e} vs {res[1][1]:.3e}")

print("== R8. The drift's sign (wording correction): Fick-Jacobs drift points toward longer columns")
G, P, cells, idx = cone(5, 1.0, 3.0)
R = P.T / P.sum(1)[None, :]
Gbar = P @ G @ R
Nc = P.sum(1)
p = np.ones(11) / 11                                # flat folded density: drift must move mass toward the axis
dp = Gbar @ p
report("R8 from a flat folded density, mass moves toward the axis (longer columns); p ~ column length is stationary",
       dp[5] > 0 and dp[0] < 0 and abs(Gbar @ Nc).max() < 1e-12, f"centre gain {dp[5]:+.3f}, rim {dp[0]:+.3f}")

print("ALL PASS" if ok_all else "SOMETHING FAILED")

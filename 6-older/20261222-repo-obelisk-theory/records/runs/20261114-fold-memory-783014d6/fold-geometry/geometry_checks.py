"""Cone versus cylinder: what in the fold's memory is geometric and what is the generator's.

Agent-written, 2026-11-14, session 783014d6; scratch only, not filed. The fold is unchanged: content is
summed down each column. All lattices are the two-dimensional meridian slice (columns i, depth levels j),
with diffusive scaling where stated (spacing h = 1/M, rates kappa / h^2). Each line prints PASS or FAIL;
a "planted" line is a wrong statement the check must reject.
"""
import numpy as np
from scipy.linalg import expm, null_space

ok_all = True


def report(name, ok, detail=""):
    global ok_all
    ok_all &= bool(ok)
    print(("PASS " if ok else "FAIL ") + name + (" | " + detail if detail else ""), flush=True)


def build(cells, links):
    idx = {c: k for k, c in enumerate(cells)}
    G = np.zeros((len(cells), len(cells)))
    for a, b, rab, rba in links:
        i, j = idx[a], idx[b]
        G[j, i] += rab; G[i, i] -= rab
        G[i, j] += rba; G[j, j] -= rba
    return G, idx


def fold_of(cells, idx, col_index):
    cols = sorted(set(col_index(c) for c in cells))
    pos = {c: k for k, c in enumerate(cols)}
    P = np.zeros((len(cols), len(cells)))
    for c, k in idx.items():
        P[pos[col_index(c)], k] = 1
    return P


def cone(M, kh=1.0, kv=1.0, kv_fn=None, sheared=False):
    """Cone lattice. kv_fn(i, j): vertical rate between (i, j) and (i, j+1). sheared: column-to-column links
    follow fractional depth (a monotone transport plan) instead of fixed depth, with the same total
    column-to-column conductance."""
    cells = [(i, j) for i in range(-M, M + 1) for j in range(M + 1) if j >= abs(i)]
    S = set(cells)
    kvf = kv_fn or (lambda i, j: kv)
    links = [((i, j), (i, j + 1), kvf(i, j), kvf(i, j)) for (i, j) in cells if (i, j + 1) in S]
    for k in range(-M, M):
        o = k + 1
        if not sheared:
            links += [((k, j), (o, j), kh, kh) for j in range(M + 1) if (k, j) in S and (o, j) in S]
            continue
        a_, b_ = (k, o) if abs(k) < abs(o) else (o, k)           # a_: longer column, b_: shorter
        Na, Nb = M - abs(a_) + 1, M - abs(b_) + 1
        for x in range(Na):
            for y in range(Nb):
                ov = max(0.0, min((x + 1) / Na, (y + 1) / Nb) - max(x / Na, y / Nb))   # overlap of the
                if ov > 1e-15:                                                        # fractional intervals
                    r = kh / Na * Na * Nb * ov
                    links.append(((a_, abs(a_) + x), (b_, abs(b_) + y), r, r))
    G, idx = build(cells, links)
    return G, fold_of(cells, idx, lambda c: c[0]), cells, idx


def parts(G, P, R):
    Q = np.eye(G.shape[0]) - R @ P
    return Q, P @ G @ R, P @ G @ Q, Q @ G @ R, Q @ G @ Q


def kubo(GA, GB, P, R):
    Q = np.eye(GA.shape[0]) - R @ P
    K0 = null_space(P)
    T = K0.T @ Q @ GA @ Q @ K0
    return P @ GB @ Q @ (K0 @ np.linalg.solve(-T, K0.T)) @ Q @ GB @ R


def uniform_lift(P):
    return P.T / P.sum(1)[None, :]


def split(G, P, cells, idx):
    """Split a lattice generator into its column part A and its column-to-column part B."""
    col = np.array([c[0] for c in cells])
    same = col[:, None] == col[None, :]
    A = np.where(same, G, 0.0)
    B = np.where(same, 0.0, G)
    A -= np.diag(A.sum(0))
    B -= np.diag(B.sum(0))
    return A, B


print("== T1. Same cells, same column lengths, same folded drift: memory decided by how links meet the columns")
for M in (1, 2, 4, 7):
    Ga, Pa, cells, idx = cone(M, 1.0, 2.0)
    Gs, Ps, _, _ = cone(M, 1.0, 2.0, sheared=True)
    R = uniform_lift(Pa)
    _, Gba, Na, Ma, _ = parts(Ga, Pa, R)
    _, Gbs, Ns, Ms, _ = parts(Gs, Ps, R)
    sym = abs(Gs - Gs.T).max()
    loc = max(abs(c1[0] - c2[0]) + abs(c1[1] - c2[1]) for c1 in cells for c2 in cells
              if Gs[idx[c2], idx[c1]] > 0 and c1 != c2)
    report(f"T1 M = {M}: fibre-following links: reversible, local (moves of at most one column and one level), "
           "same folded drift as the fixed-depth cone, and no memory",
           sym < 1e-12 and loc <= 2 and abs(Gba - Gbs).max() < 1e-12 and abs(Ns).max() < 1e-12 and abs(Ms).max() < 1e-12,
           f"fixed-depth cone in-coupling {abs(Na).max():.2f}, fibre-following {abs(Ns).max():.1e}")

print("== T2. The axis-aligned class: the first-order memory is kh^2 times a geometric resistance")


def green_end(c):
    """Endpoint value of the mean-zero Green function of a path with link conductances c (cells uniform)."""
    N = len(c) + 1
    return sum((1 - (l + 1) / N) ** 2 / c[l] for l in range(N - 1))


rng = np.random.default_rng(20261114)
worst = 0.0
for M in (3, 6, 9):
    kvtab = {(i, j): rng.uniform(0.3, 4.0) for i in range(-M, M + 1) for j in range(M + 1)}
    G, P, cells, idx = cone(M, 1.0, kv_fn=lambda i, j: kvtab[i, j])
    A, B = split(G, P, cells, idx)
    R = uniform_lift(P)
    C1 = kubo(A, B, P, R)
    Gbar = P @ B @ R
    for k in range(1, M):
        o = k + 1
        Nk = M - k + 1
        c = np.zeros(2 * M + 1); c[o + M:] = 1.0
        p = c * P.sum(1)
        ratio = (-(C1 @ p)[o + M:].sum()) / (-(Gbar @ p)[o + M:].sum())
        pred = -green_end([kvtab[k, j] for j in range(k, M)]) / (Nk - 1)
        worst = max(worst, abs(ratio - pred))
report("T2a random vertical rates: per-link first-order factor = -kh * sum_l (1 - l/N)^2 / c_l / (N - 1), exactly",
       worst < 1e-10, f"worst deviation {worst:.1e}")
report("T2b with unit rates the sum is (N - 1)(2N - 1)/(6N)",
       max(abs(green_end(np.ones(N - 1)) - (N - 1) * (2 * N - 1) / (6 * N)) for N in range(2, 40)) < 1e-12, "")
# continuum limit of the per-link factor with a smooth vertical-diffusivity profile kv(x) = 1 + 3 x^2 (x = depth
# from the side as a fraction of the column): prediction -(kh/kv0) * int_0^1 (1 - x)^2 / (1 + 3 x^2) dx
xs = np.linspace(0, 1, 200001)
pred_cont = -np.trapezoid((1 - xs) ** 2 / (1 + 3 * xs ** 2), xs)
vals = []
for Nn in (10, 40, 160, 640):
    # diffusive scaling: link conductance kv(x)/h^2, horizontal rate kh/h^2 with kh = 1, h = w/N, w = 1
    h = 1.0 / Nn
    c = np.array([(1 + 3 * ((l + 0.5) * h) ** 2) / h ** 2 for l in range(Nn - 1)])
    vals.append(-(1 / h ** 2) * green_end(c) / (Nn - 1))
report("T2c continuum limit: factor -> -(kh/w) int (1 - x/w)^2 / kv dx (here kv = 1 + 3x^2)",
       abs(vals[-1] - pred_cont) < 2e-3 and abs(vals[-1] - pred_cont) < abs(vals[0] - pred_cont),
       "lattice " + ", ".join(f"{v:.5f}" for v in vals) + f" -> continuum {pred_cont:.5f}")
# both ends slanted: a tilted channel (all columns the same length) and a double cone (opposite slopes)
def path_green(N):
    Lp = np.diag(np.r_[1, 2 * np.ones(N - 2), 1]) - np.diag(np.ones(N - 1), 1) - np.diag(np.ones(N - 1), -1)
    Gp = np.linalg.pinv(Lp)
    return Gp[0, 0], Gp[0, N - 1], Gp[N - 1, N - 1]


def row_lattice(cols, kh=1.0, kv=1.0):
    """Columns given as {i: (top, bottom)} levels; fixed-depth links between neighbours, vertical within."""
    cells = [(i, j) for i, (t, b) in cols.items() for j in range(t, b + 1)]
    S = set(cells)
    links = [((i, j), (i + 1, j), kh, kh) for (i, j) in cells if (i + 1, j) in S]
    links += [((i, j), (i, j + 1), kv, kv) for (i, j) in cells if (i, j + 1) in S]
    G, idx = build(cells, links)
    return G, fold_of(cells, idx, lambda c: c[0]), cells, idx


def link_factor(cols, kv, prof, link):
    G, P, cells, idx = row_lattice(cols, 1.0, kv)
    A, B = split(G, P, cells, idx)
    R = uniform_lift(P)
    C1 = kubo(A, B, P, R)
    Gbar = P @ B @ R
    keys = sorted(cols)
    p = np.array([prof(i) * (cols[i][1] - cols[i][0] + 1) for i in keys])
    beyond = [n_ for n_, i in enumerate(keys) if i > link]
    return (C1 @ p)[beyond].sum() / (Gbar @ p)[beyond].sum()


worst_t, worst_d, lim = 0.0, 0.0, {}
for N in (4, 7, 12, 20):
    kv = 3.0
    tilt = {i: (i, i + N - 1) for i in range(7)}
    f_t = link_factor(tilt, kv, lambda i: float(i), 3)
    gtt, gtb, gbb = path_green(N)
    worst_t = max(worst_t, abs(f_t + (gtt + gbb - 2 * gtb) / (N - 1) / kv))
    Md = N // 2 + 2
    dia = {i: (abs(i), 2 * Md - abs(i)) for i in range(-Md, Md + 1)}
    k_ = 1
    Nk = 2 * Md - 2 * k_ + 1
    gtt, gtb, gbb = path_green(Nk)
    f_d = link_factor(dia, kv, lambda i: 1.0 if i > k_ else 0.0, k_)
    worst_d = max(worst_d, abs(f_d + (gtt + gbb + 2 * gtb) / (Nk - 2) / kv))
    lim[N] = (f_t * kv, f_d * kv)
report("T2d tilted channel (equal column lengths, both ends slope 1) and double cone (opposite end slopes): exact "
       "per-link factors match the two-end Green formula", max(worst_t, worst_d) < 1e-10,
       f"worst deviations {worst_t:.1e}, {worst_d:.1e}")
Nbig = 400
gtt, gtb, gbb = path_green(Nbig)
report("T2e continuum limits: tilted channel -> -kh/kv (three times the cone), double cone -> -kh/(3 kv); "
       "so the cone's memory comes from slanted ends, not from unequal column lengths",
       abs((gtt + gbb - 2 * gtb) / (Nbig - 1) - 1) < 0.01 and abs((gtt + gbb + 2 * gtb) / (Nbig - 2) - 1 / 3) < 0.01,
       f"at N = {Nbig}: {(gtt + gbb - 2 * gtb) / (Nbig - 1):.4f} and {(gtt + gbb + 2 * gtb) / (Nbig - 2):.4f} (times kh/kv); "
       "small lattices: " + ", ".join(f"N={k}: {v[0]:+.3f}, {v[1]:+.3f}" for k, v in lim.items()))

print("== T3. Order in the wavenumber and behaviour under refinement")


def ring_mode(cj, kv_links, q, hcol):
    """Translation-invariant flat cylinder on a ring: column-to-column rate cj[j] at level j, vertical link
    conductances kv_links. For the Fourier wave q: first-order memory c1(q) and drift g(q) (per unit content)."""
    N = len(cj)
    A = np.zeros((N, N))
    for l, c in enumerate(kv_links):
        A[l, l] -= c; A[l + 1, l + 1] -= c; A[l, l + 1] += c; A[l + 1, l] += c
    lam = 2 - 2 * np.cos(q * hcol)
    B = -lam * np.diag(cj)
    one = np.ones(N)
    R = one / N
    Q = np.eye(N) - np.outer(R, one)
    K0 = null_space(one[None, :])
    T = K0.T @ Q @ A @ Q @ K0
    c1 = one @ B @ Q @ (K0 @ np.linalg.solve(-T, K0.T)) @ Q @ B @ R
    g = one @ B @ R
    return c1, g


qs = np.array([2 * np.pi, 4 * np.pi, 8 * np.pi])          # wavelengths 1, 1/2, 1/4 of a unit-depth column
tab = {}
for Mref in (8, 16, 32, 64):
    h = 1.0 / Mref
    kvl = np.full(Mref - 1, 10.0 / h ** 2)
    smooth = (1.0 + 0.5 * np.cos(np.pi * (np.arange(Mref) + 0.5) * h)) / h ** 2
    rr = np.random.default_rng(Mref)
    rand = rr.uniform(0.5, 1.5, (6, Mref)) / h ** 2
    row = {}
    for name, cj in (("uniform", np.full(Mref, 1.0 / h ** 2)), ("smooth", smooth)):
        row[name] = [ring_mode(cj, kvl, q, h) for q in qs]
    row["random"] = [[ring_mode(r_, kvl, q, h) for q in qs] for r_ in rand]
    tab[Mref] = row
ratio = lambda cg: cg[0] / cg[1]
u_max = max(abs(ratio(x)) for M_ in tab for x in tab[M_]["uniform"])
sm = {M_: np.array([ratio(x) for x in tab[M_]["smooth"]]) for M_ in tab}
rd = {M_: np.array([[ratio(x) for x in draw] for draw in tab[M_]["random"]]).mean(0) for M_ in tab}
report("T3a flat cylinder, uniform rates: no first-order memory at any refinement or wavelength", u_max < 1e-12,
       f"largest |c1/g| {u_max:.1e}")
lamq = {M_: np.array([2 - 2 * np.cos(q / M_) for q in qs]) for M_ in tab}      # lattice wave factor
report("T3b flat cylinder, smooth depth-varying horizontal rate: memory/drift proportional to the lattice wave "
       "factor (fourth order in q), with a finite limit under refinement",
       all(np.ptp(sm[M_] / lamq[M_]) < 1e-6 * abs(sm[M_][0] / lamq[M_][0]) for M_ in tab)
       and abs(sm[64][0] / sm[32][0] - 1) < 0.02,
       "c1/g at q = 2pi: " + ", ".join(f"M={M_} {sm[M_][0]:.2e}" for M_ in tab)
       + f"; at M = 64, ratios for q = 2pi, 4pi, 8pi: {sm[64][0]:.3e}, {sm[64][1]:.3e}, {sm[64][2]:.3e}")
report("T3c flat cylinder, random depth pattern of horizontal rates (the same pattern for every column pair): "
       "fading like 1/M under refinement (its q-dependence has the exact form of T3b)",
       abs(np.polyfit(np.log([8, 16, 32, 64]), np.log([abs(rd[M_][0]) for M_ in tab]), 1)[0] + 1) < 0.25,
       "c1/g at q = 2pi (mean of 6 draws): " + ", ".join(f"M={M_} {rd[M_][0]:.2e}" for M_ in tab)
       + f"; slope {np.polyfit(np.log([8, 16, 32, 64]), np.log([abs(rd[M_][0]) for M_ in tab]), 1)[0]:.2f}")
# the cone under the same diffusive scaling: per-link factor at fixed physical column length is q-independent
cone_fac = {}
for Mref in (8, 16, 32, 64):
    h = 1.0 / Mref
    N = Mref + 1 - Mref // 2                      # the column halfway to the rim, length w = 1/2 + h
    cone_fac[Mref] = -(1.0 / h ** 2) * green_end(np.full(N - 1, 10.0 / h ** 2)) / (N - 1)
report("T3d cone, same scaling (kh = 1, kv = 10): the per-link factor (q-independent by T2a, so second order in q) "
       "tends to -kh/(3 kv) = -0.0333",
       abs(cone_fac[64] + 1 / 30) < 1e-3, ", ".join(f"M={M_} {v:.5f}" for M_, v in cone_fac.items()))

print("== T3e. An irregular graph: a flat cylinder with randomly missing column-to-column links")
dil = {}
for Mref in (6, 12, 24):
    h = 1.0 / Mref
    Lc = 12
    vals_ = []
    for draw in range(3):
        rr = np.random.default_rng(1000 * Mref + draw)
        cells = [(i, j) for i in range(Lc) for j in range(Mref)]
        keep = rr.uniform(size=(Lc, Mref)) > 0.3
        links = [((i, j), ((i + 1) % Lc, j), 1 / h ** 2, 1 / h ** 2) for i in range(Lc) for j in range(Mref) if keep[i, j]]
        links += [((i, j), (i, j + 1), 10 / h ** 2, 10 / h ** 2) for i in range(Lc) for j in range(Mref - 1)]
        G, idx = build(cells, links)
        P = fold_of(cells, idx, lambda c: c[0])
        A, B = split(G, P, cells, idx)
        R = uniform_lift(P)
        C1 = kubo(A, B, P, R)
        Gbar = P @ B @ R
        v = np.cos(2 * np.pi * np.arange(Lc) / Lc)
        vals_.append((v @ C1 @ v) / (v @ Gbar @ v))
    dil[Mref] = np.mean(np.abs(vals_))
sl = np.polyfit(np.log(list(dil)), np.log(list(dil.values())), 1)[0]
report("T3e randomly missing links (30%, independent for each column pair): the FIRST-ORDER estimate of the memory "
       "grows about in proportion to M, so the first-order expansion fails under refinement (the exact memory stays "
       "finite: memory_time.py)", 0.7 < sl < 1.3,
       ", ".join(f"M={M_} {v:.2e}" for M_, v in dil.items()) + f"; slope {sl:.2f}")
report("T3e planted ('random irregular graphs: the first-order memory fades under refinement') is rejected",
       not (sl < -0.5), "")

print("== T4. The kernel's onset: half-order for a slanted end, regular for smooth bulk variation")


def end_kernel(c, s_list):
    """Side-cell value of the hidden propagator of a path with conductances c, minus the column mean."""
    N = len(c) + 1
    A = np.zeros((N, N))
    for l, cc in enumerate(c):
        A[l, l] -= cc; A[l + 1, l + 1] -= cc; A[l, l + 1] += cc; A[l + 1, l] += cc
    lam, U = np.linalg.eigh(A)
    keep = lam < -1e-9 * abs(lam).max()
    return np.array([(U[0, keep] ** 2 * np.exp(lam[keep] * s)).sum() for s in s_list])


def bulk_kernel(c, eta, s_list):
    N = len(c) + 1
    A = np.zeros((N, N))
    for l, cc in enumerate(c):
        A[l, l] -= cc; A[l + 1, l + 1] -= cc; A[l, l + 1] += cc; A[l + 1, l] += cc
    lam, U = np.linalg.eigh(A)
    keep = lam < -1e-9 * abs(lam).max()
    e = eta - eta.mean()
    wts = (U[:, keep].T @ e) ** 2 / N
    return np.array([(wts * np.exp(lam[keep] * s)).sum() for s in s_list])


Nn = 800
h = 1.0 / Nn
xmid = (np.arange(Nn - 1) + 0.5) * h
kvprof = 2.0 + np.sin(3 * xmid)                       # smooth vertical diffusivity, 2.0 at the slanted end
c = kvprof / h ** 2
ss = np.array([4e-5, 1e-4, 3e-4, 1e-3, 3e-3])          # between the cell time h^2/kv and the column time 1/kv
ke = end_kernel(c, ss) / h                             # per unit length
plateau = ke / (1 / np.sqrt(np.pi * 2.0 * ss) - 1.0)   # the column mean (1/w, w = 1) is removed by the fold
eta = np.cos(np.pi * (np.arange(Nn) + 0.5) * h)
kb = bulk_kernel(c, eta, ss)
report("T4a slanted end: K(s) = 1/sqrt(pi kv_side s) - 1/w, set by the vertical diffusivity at the side itself",
       abs(plateau[:3] - 1).max() < 0.02, "K / prediction: " + ", ".join(f"{v:.3f}" for v in plateau)
       + " (the drift at the larger lags is the diffusivity rising away from the side)")
pl_avg = ke[:3] / (1 / np.sqrt(np.pi * kvprof.mean() * ss[:3]) - 1.0)
report("T4a planted ('set by the column-average diffusivity') is rejected", abs(pl_avg - 1).max() > 0.05,
       "K / average-diffusivity prediction: " + ", ".join(f"{v:.3f}" for v in pl_avg))
report("T4b smooth bulk variation: the kernel is finite at zero lag, so sqrt(s) K(s) -> 0",
       kb[0] / kb[-1] < 1.5 and (np.sqrt(ss) * kb)[0] < 0.2 * (np.sqrt(ss) * kb)[-1],
       f"K at s = {ss[0]:.0e}: {kb[0]:.3e}; at {ss[-1]:.0e}: {kb[-1]:.3e}")
# the full cone lattice reproduces the column-local onset on an off-axis link
M = 14
G, P, cells, idx = cone(M, 1.0, 200.0)
A, B = split(G, P, cells, idx)
R = uniform_lift(P)
Q, Gb, Nc, Mc, H = parts(G, P, R)
k, o = 4, 5
cvec = np.zeros(2 * M + 1); cvec[o + M:] = 1.0
p = cvec * P.sum(1)
errs = []
Nk = M - k + 1
for s in (0.003, 0.01, 0.03):
    flux = (Nc @ expm(H * s) @ Mc @ p)[o + M:].sum()       # flux k -> o = gain of the columns beyond k
    pred = 1.0 * end_kernel(np.full(Nk - 1, 200.0), [s])[0] * 1.0 * (cvec[o + M] - cvec[k + M])
    errs.append(abs(flux / pred - 1))
report("T4c full cone lattice, off-axis link, fast column mixing: kernel = kh^2 x column end kernel",
       max(errs) < 0.05, "relative deviations " + ", ".join(f"{e:.3f}" for e in errs))

print("== T5. How much hidden information prediction needs: accuracy, horizon, relaxation")


def info_rank(G, P, R, eps_list, T_list):
    Q, Gb, N_, M_, H = parts(G, P, R)
    K0 = null_space(P)
    Hk = K0.T @ H @ K0
    Hk = (Hk + Hk.T) / 2
    lam, U = np.linalg.eigh(Hk)
    Nk = N_ @ K0 @ U
    D = np.diag(1 / (P @ np.full(G.shape[0], 1 / G.shape[0])))
    C = Nk.T @ D @ Nk
    a = -lam
    scale = abs(G).max() ** 2
    r = np.linalg.matrix_rank(C, tol=1e-10 * scale) if abs(C).max() > 1e-20 * scale else 0
    if r == 0:
        return {(T, e): 0 for T in T_list for e in eps_list}, 0, a.min(), a.max()
    out = {}
    for T in T_list:
        S = a[:, None] + a[None, :]
        F = 1 / S if np.isinf(T) else (1 - np.exp(-S * T)) / S
        W = C * F
        sv = np.sqrt(np.clip(np.linalg.eigvalsh((W + W.T) / 2)[::-1], 0, None))
        for eps in eps_list:
            out[T, eps] = int((sv > eps * sv[0]).sum()) if sv[0] > 0 else 0
    return out, r, a.min(), a.max()


eps_list = [1e-2, 1e-4, 1e-6]
T_list = [1e-4, 1e-3, 1e-2, 1e-1, np.inf]
fails = 0
lines = []
for M in (4, 8, 12):
    h = 1.0 / M
    G, P, cells, idx = cone(M, 1.0 / h ** 2, 10.0 / h ** 2)
    out, r, lo, hi = info_rank(G, P, uniform_lift(P), eps_list, T_list)
    for eps in eps_list:
        bound = r * (1 + int(np.ceil(np.log(4 * hi / lo) * np.log(4 / eps ** 2) / np.pi ** 2)))
        for T in T_list:
            fails += int(out[T, eps] > (bound if np.isinf(T) else 2 * bound))
    lines.append(f"M={M}: hidden {M * M}, coupling rank {r}, relaxation range {hi / lo:.0f}; needed at T = inf: "
                 + ", ".join(f"eps {e:.0e} -> {out[np.inf, e]}" for e in eps_list)
                 + "; at eps 1e-4 by horizon: " + ", ".join(f"T={T} -> {out[T, 1e-4]}" for T in T_list))
for l in lines:
    print("     " + l)
report("T5a cone: needed hidden numbers <= coupling rank x (1 + log(4 Lambda/lambda) log(4/eps^2)/pi^2) "
       "(twice that at finite horizon). VACUOUS at these sizes: the bound exceeds the hidden dimension",
       fails == 0, f"violations {fails}")
mono = True
for M in (4, 8):
    h = 1.0 / M
    G, P, cells, idx = cone(M, 1.0 / h ** 2, 10.0 / h ** 2)
    out, r, lo, hi = info_rank(G, P, uniform_lift(P), [1e-4], T_list)
    seq = [out[T, 1e-4] for T in T_list]
    mono &= all(seq[i] <= seq[i + 1] for i in range(len(seq) - 1))
report("T5b on the uniform cones tried (eps 1e-4), the relative count does not fall with the horizon", mono, "")
# not true in general (found by the adversarial check): the count is relative to the largest singular value,
# which grows too. H = diag(-1, -1e6), coupling = identity, eps = 1e-2.
lamH = np.array([1.0, 1e6])
rel_counts, abs_counts = [], []
for T in (1e-8, 1e-6, 1e-4, 1e-2, 1.0, np.inf):
    S = 2 * lamH
    Wd = 1 / S if np.isinf(T) else (1 - np.exp(-S * T)) / S
    sv = np.sqrt(Wd)
    rel_counts.append(int((sv > 1e-2 * sv.max()).sum()))
    abs_counts.append(int((sv > 1e-5).sum()))
report("T5b planted ('the relative count never falls as the horizon grows') is rejected; the count above a FIXED "
       "threshold does not fall", rel_counts[0] > rel_counts[-1] and all(abs_counts[i] <= abs_counts[i + 1]
                                                                         for i in range(len(abs_counts) - 1)),
       f"relative counts by horizon {rel_counts}; fixed-threshold counts {abs_counts}")
Gc, Pc, cells, idx = cone(6, 36.0, 360.0, sheared=True)
outc, rc, _, _ = info_rank(Gc, Pc, uniform_lift(Pc), eps_list, [np.inf])
report("T5c cone with fibre-following links: no hidden number is ever needed", rc == 0 and max(outc.values()) == 0, "")
# one column coupled at its end, refined: does the per-column count settle?
per_col = {}
for Nn in (25, 50, 100, 200, 400):
    lam_ = 4 * np.sin(np.arange(1, Nn) * np.pi / (2 * Nn)) ** 2 * Nn ** 2      # diffusive scaling, unit length
    U0 = np.sqrt(2.0 / Nn) * np.cos(np.arange(1, Nn) * np.pi / (2 * Nn))        # end values of the modes
    W = np.outer(U0, U0) / (lam_[:, None] + lam_[None, :])
    sv = np.sqrt(np.clip(np.linalg.eigvalsh(W)[::-1], 0, None))
    per_col[Nn] = [int((sv > e * sv[0]).sum()) for e in eps_list]
print("     one end-coupled column, cells -> needed numbers at eps 1e-2, 1e-4, 1e-6: "
      + "; ".join(f"{k_}: {v}" for k_, v in per_col.items()))
bnd = {Nn: [1 + int(np.ceil(np.log(4 * Nn ** 2) * np.log(4 / e ** 2) / np.pi ** 2)) for e in eps_list] for Nn in per_col}
report("T5d one end-coupled column under refinement: within the (non-vacuous) bound 1 + log(4N^2) log(4/eps^2)/pi^2, "
       "and still growing slowly with N (the continuum values are 12, 39, 82: adv_t5d_cont.py)",
       all(per_col[Nn][k_] <= bnd[Nn][k_] for Nn in per_col for k_ in range(3)) and per_col[400][2] > per_col[200][2],
       "bounds at N = 400: " + ", ".join(str(b) for b in bnd[400]))
report("T5d planted ('the count at every fixed accuracy has stopped growing by N = 400') is rejected",
       per_col[400] != per_col[200], "")

print("ALL PASS" if ok_all else "SOMETHING FAILED")

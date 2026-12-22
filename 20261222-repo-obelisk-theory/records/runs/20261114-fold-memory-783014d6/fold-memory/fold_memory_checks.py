"""Checks for the fold-to-memory problem (agent-written, 2026-11-14, session 783014d6; scratch, not filed).

Conventions.
  Forward generator G: G[y, x] is the rate of x -> y (x != y); columns sum to zero; d rho/dt = G rho.
  Fold P (m x n): P[z, x] = 1 when cell x lies in column z.  Lift R (n x m): P R = I.  Q = I - R P.
  Folded drift Gbar = P G R; in-coupling N = P G Q; out-coupling M = Q G R; hidden generator H = Q G Q.
  Memory kernel K(s) = N exp(H s) M; unresolved-initial term f(t) = N exp(H t) Q rho0.
Each check prints PASS/FAIL.  A line marked "planted" is a wrong statement the check must reject;
it prints PASS when the wrong statement is rejected.
"""
import numpy as np
from scipy.linalg import expm, null_space

rng = np.random.default_rng(20261114)
ok_all = True


def report(name, ok, detail=""):
    global ok_all
    ok_all &= bool(ok)
    print(("PASS " if ok else "FAIL ") + name + (" | " + detail if detail else ""), flush=True)


def fold_matrix(f, m):
    P = np.zeros((m, len(f)))
    P[f, np.arange(len(f))] = 1.0
    return P


def lift(P, pi):
    """R = D_pi P^T D_pibar^{-1}: each column's stationary profile."""
    pib = P @ pi
    return (pi[:, None] * P.T) / pib[None, :]


def stationary(G):
    k = null_space(G)
    v = k[:, 0]
    return v / v.sum()


def parts(G, P, R):
    Q = np.eye(G.shape[0]) - R @ P
    return Q, P @ G @ R, P @ G @ Q, Q @ G @ R, Q @ G @ Q


def random_generator(n):
    W = rng.uniform(0, 1, (n, n))
    np.fill_diagonal(W, 0)
    return W - np.diag(W.sum(0))


def random_reversible(n, sparsity=0.0):
    pi = rng.uniform(0.5, 2, n)
    pi /= pi.sum()
    C = rng.uniform(0, 1, (n, n)) * (rng.uniform(0, 1, (n, n)) >= sparsity)
    C = np.triu(C, 1)
    C = C + C.T
    W = C / pi[None, :]          # rate x -> y = C[y, x] / pi[x]: detailed balance with pi
    np.fill_diagonal(W, 0)
    return W - np.diag(W.sum(0)), pi


def hidden_inverse(X, P):
    """(-X)^{-1} on ker P, for X mapping ker P into itself; returned as an n x n matrix acting on ker P."""
    K0 = null_space(P)
    T = K0.T @ X @ K0
    return K0 @ np.linalg.solve(-T, K0.T)


def weighted_psd(X, w, tol=1e-10):
    """X self-adjoint and >= 0 in <p, q> = sum p q / w."""
    S = X / w[:, None]
    sym = np.abs(S - S.T).max()
    ev = np.linalg.eigvalsh((S + S.T) / 2).min()
    return sym < tol and ev > -tol, sym, ev


def joint3(G, P, pi, h):
    """Stationary joint law J[a, b, c] of (Z0, Z1, Z2) sampled every h."""
    Ph = expm(h * G)
    m = P.shape[0]
    J = np.zeros((m, m, m))
    for a in range(m):
        v1 = Ph @ (P[a] * pi)
        for b in range(m):
            J[a, b, :] = P @ (Ph @ (P[b] * v1))
    return J


def kl_terms(p_cond, q_ref):
    """sum_c q [r log r - r + 1], r = p/q: KL(p || q) written as a sum of non-negative O(delta^2) terms."""
    mask = q_ref > 0
    r = np.where(mask, p_cond / np.where(mask, q_ref, 1), 1.0)
    d = r - 1
    t = np.where(d > -1, (1 + d) * np.log1p(np.maximum(d, -1 + 1e-300)) - d, 1.0)
    return float((q_ref * t).sum())


def cmi3(J):
    """I(Z2 ; Z0 | Z1) in nats from a joint law J[a, b, c]."""
    Pb = J.sum((0, 2))
    Pab = J.sum(2)
    Pbc = J.sum(0)
    tot = 0.0
    for a in range(J.shape[0]):
        for b in range(J.shape[1]):
            if Pab[a, b] <= 0:
                continue
            tot += Pab[a, b] * kl_terms(J[a, b] / Pab[a, b], Pbc[b] / Pb[b])
    return tot


print("== A. The exact eliminated-variable law (any generator, any fold, any lift)")
n, m = 9, 3
f = np.repeat(np.arange(m), 3)
P = fold_matrix(f, m)
worst, worst_planted = 0.0, np.inf
for trial in range(20):
    G = random_generator(n)
    R = rng.uniform(0.1, 1, (n, m)) * P.T
    R /= R.sum(0, keepdims=True)
    rho0 = rng.uniform(0, 1, n)
    rho0 /= rho0.sum()
    Q, Gb, N, M_, H = parts(G, P, R)
    for z in [3.0, 5 + 2j, 8 - 3j, 12.0, 20 + 7j]:
        lhs = P @ np.linalg.solve(z * np.eye(n) - G, rho0)
        sol = np.linalg.solve(z * np.eye(n) - H, np.hstack([M_, (Q @ rho0)[:, None]]))
        Khat, fhat = N @ sol[:, :m], N @ sol[:, m]
        rhs = np.linalg.solve(z * np.eye(m) - Gb - Khat, P @ rho0 + fhat)
        rhs_pl = np.linalg.solve(z * np.eye(m) - Gb - Khat, P @ rho0)
        worst = max(worst, abs(lhs - rhs).max())
        worst_planted = min(worst_planted, abs(lhs - rhs_pl).max())
report("A1 folded law = drift + memory kernel + unresolved-initial term (Laplace domain, 100 cases)",
       worst < 1e-12, f"worst {worst:.1e}")
report("A1 planted (drop the unresolved-initial term) is rejected", worst_planted > 1e-6,
       f"smallest error {worst_planted:.1e}")
# the kernel vanishes when either coupling does, for every lift
Gp = random_generator(3)
Gy = random_generator(3)
Gprod = np.kron(Gp, np.eye(3)) + np.kron(np.eye(3), Gy)       # x = (z, y), z = x // 3: lumpable by construction
R = rng.uniform(0.1, 1, (n, m)) * P.T
R /= R.sum(0, keepdims=True)
Q, Gb, N, M_, H = parts(Gprod, P, R)
report("A2 product chain: in-coupling zero, so no memory and no initial term, for an arbitrary lift",
       abs(N).max() < 1e-12, f"|N| {abs(N).max():.1e}; |M| {abs(M_).max():.2f} (out-coupling need not vanish)")

print("== B. Reversible dynamics: the four conditions are one")
worst_adj, worst_d2, min_d2, worst_psd, worst_cm, worst_bounds = 0, 0, np.inf, 0, 0, 0
for trial in range(200):
    G, pi = random_reversible(n, sparsity=0.3 * (trial % 2))
    if np.linalg.matrix_rank(null_space(G)) != 1:
        continue
    R = lift(P, pi)
    pib = P @ pi
    Q, Gb, N, M_, H = parts(G, P, R)
    worst_adj = max(worst_adj, abs(N - np.diag(pib) @ M_.T @ np.diag(1 / pi)).max())
    d2 = P @ G @ G @ R - Gb @ Gb
    worst_d2 = max(worst_d2, abs(d2 - N @ M_).max() / abs(d2).max())
    min_d2 = min(min_d2, abs(d2).max())
    for s in [0, 0.2, 1.0, 3.0]:
        ok, sym, ev = weighted_psd(N @ expm(H * s) @ M_, pib)
        worst_psd = max(worst_psd, sym, -ev)
    # complete monotonicity: K(s) = sum_k exp(-lam_k s) C_k with lam_k >= 0 and each C_k weighted-PSD
    Dh, Dhi = np.diag(np.sqrt(pi)), np.diag(1 / np.sqrt(pi))
    S = Dhi @ H @ Dh
    lam, U = np.linalg.eigh((S + S.T) / 2)
    W_ = U.T @ Dhi @ M_                 # row k: w_k = u_k^T D^{-1/2} M
    for k in range(n):
        Ck = N @ Dh @ np.outer(U[:, k], U[:, k]) @ Dhi @ M_
        ok, sym, ev = weighted_psd(Ck, pib)
        worst_cm = max(worst_cm, sym, -ev, max(lam[k], 0) * (abs(W_[k]).max() > 1e-9))
    # two-sided bound: K(0)/lam_max <= integral of K <= K(0)/lam_min (weighted Loewner order)
    Hinv = hidden_inverse(H, P)
    Kint = N @ Hinv @ M_
    K0 = N @ M_
    ev_h = np.linalg.eigvals(Q @ G @ Q @ null_space(P) @ null_space(P).T)
    lamQ = -np.linalg.eigvalsh(null_space(P).T @ Dhi @ H @ Dh @ null_space(P))
    T = null_space(P).T @ (Dhi @ H @ Dh) @ null_space(P)
    # hidden spectrum in the weighted sense: eigenvalues of -H on ker P (H is self-adjoint there)
    lam_h = np.sort(-np.real(np.linalg.eigvals(null_space(P).T @ H @ null_space(P))))
    lo, hi = lam_h[0], lam_h[-1]
    a = weighted_psd(Kint - K0 / hi, pib)
    b = weighted_psd(K0 / lo - Kint, pib)
    worst_bounds = max(worst_bounds, -a[2], -b[2])
report("B1 in-coupling = adjoint of out-coupling: N = D_pibar M^T D_pi^{-1}", worst_adj < 1e-12,
       f"worst {worst_adj:.1e}")
report("B2 second-moment identity: P G^2 R - (P G R)^2 = N M", worst_d2 < 1e-12, f"worst relative {worst_d2:.1e}")
report("B2 and it is non-zero for generic reversible chains", min_d2 > 1e-6, f"smallest {min_d2:.1e}")
report("B3 memory kernel self-adjoint and non-negative in the weighted inner product, at every lag",
       worst_psd < 1e-10, f"worst {worst_psd:.1e}")
report("B4 memory kernel completely monotone: a sum of decaying exponentials with non-negative weights",
       worst_cm < 1e-10, f"worst {worst_cm:.1e}")
report("B5 K(0)/(fastest hidden rate) <= total memory <= K(0)/(slowest hidden rate)", worst_bounds < 1e-10,
       f"worst violation {worst_bounds:.1e}")

# lumpable reversible chain and its perturbation; the stationary one-step conditional mutual information
Gz, piz = random_reversible(3)
Gy, piy = random_reversible(3)
G = np.kron(Gz, np.eye(3)) + np.kron(np.eye(3), Gy)
pi = np.kron(piz, piy)
R = lift(P, pi)
Q, Gb, N, M_, H = parts(G, P, R)
cmi_lump = cmi3(joint3(G, P, pi, 0.7))
report("B6 reversible product chain: N = M = 0, second-moment defect 0, stationary CMI 0",
       max(abs(N).max(), abs(M_).max(), abs(P @ G @ G @ R - Gb @ Gb).max()) < 1e-12 and cmi_lump < 1e-14,
       f"CMI {cmi_lump:.1e}")
# perturb one conductance across columns: (z=0,y=0) <-> (z=1,y=1)
x, y = 0, 4
c = 0.3
G2 = G.copy()
G2[y, x] += c / pi[x]; G2[x, x] -= c / pi[x]
G2[x, y] += c / pi[y]; G2[y, y] -= c / pi[y]
R2 = lift(P, pi)
Q, Gb, N, M_, H = parts(G2, P, R2)
cm = [cmi3(joint3(G2, P, pi, h)) for h in (0.05, 0.3, 1.0)]
report("B6 one extra cross-column conductance: all three couplings non-zero, CMI > 0 at every sampling step",
       min(abs(N).max(), abs(M_).max()) > 1e-3 and min(cm) > 1e-20,
       "CMI " + ", ".join(f"{v:.2e}" for v in cm))

print("== C. Without reversibility: zero memory at stationarity, yet no autonomous folded law")
# Ring of 3 columns; each column holds a hidden bit. Bit 0 steps clockwise, bit 1 anticlockwise, both at
# rate kap; the bit flips 0->1 at rate a and 1->0 at rate b; a step lands with a fresh bit drawn (b, a)/(a+b).
a_, b_, kap = 0.7, 1.9, 1.3
r0 = np.array([b_, a_]) / (a_ + b_)
n6, m3 = 6, 3
G = np.zeros((n6, n6))
for z in range(3):
    x0, x1 = 2 * z, 2 * z + 1
    G[x1, x0] += a_; G[x0, x0] -= a_
    G[x0, x1] += b_; G[x1, x1] -= b_
    for src, dst in ((x0, (z + 1) % 3), (x1, (z - 1) % 3)):
        for bit in (0, 1):
            G[2 * dst + bit, src] += kap * r0[bit]
        G[src, src] -= kap
P6 = fold_matrix(np.repeat(np.arange(3), 2), 3)
pi6 = stationary(G)
R6 = lift(P6, pi6)
Q, Gb, N, M_, H = parts(G, P6, R6)
J = joint3(G, P6, pi6, 0.8)
cm_c = cmi3(J)
rev = np.abs(G * pi6[None, :] - (G * pi6[None, :]).T).max()
rho0 = np.zeros(n6); rho0[0] = 1.0       # start at column 0 with bit 0 known
dev = max(abs(P6 @ expm(t * G) @ rho0 - expm(t * Gb) @ (P6 @ rho0)).max() for t in (0.2, 0.5, 1.0))
report("C1 the compass ring is not reversible, its out-coupling vanishes, its in-coupling does not",
       rev > 1e-3 and abs(M_).max() < 1e-12 and abs(N).max() > 0.1,
       f"detailed-balance defect {rev:.2f}; |M| {abs(M_).max():.1e}; |N| {abs(N).max():.2f}")
report("C2 second-moment defect is zero although the fold is not autonomous (reversibility is needed in B)",
       abs(P6 @ G @ G @ R6 - Gb @ Gb).max() < 1e-12, "")
report("C3 stationary folded process: one-step CMI = 0", cm_c < 1e-14, f"CMI {cm_c:.1e}")
report("C4 from a known hidden bit, the folded density leaves the autonomous law", dev > 0.01,
       f"largest gap {dev:.3f}")

print("== D. The lattice cone: where memory enters")


def lattice(Mlev, kh_fn, up_fn, down_fn, flat=False):
    cells = [(i, j) for i in range(-Mlev, Mlev + 1) for j in range(0 if flat else abs(i), Mlev + 1)]
    idx = {cc: k for k, cc in enumerate(cells)}
    nn = len(cells)
    Gl = np.zeros((nn, nn))

    def rate(s, t, r):
        Gl[idx[t], idx[s]] += r
        Gl[idx[s], idx[s]] -= r
    for (i, j) in cells:
        if (i + 1, j) in idx:
            r = kh_fn(i, j)
            rate((i, j), (i + 1, j), r)
            rate((i + 1, j), (i, j), r)
        if (i, j + 1) in idx:
            rate((i, j), (i, j + 1), up_fn(i, j))
            rate((i, j + 1), (i, j), down_fn(i, j))
    fl = np.array([i + Mlev for (i, j) in cells])
    return Gl, fold_matrix(fl, 2 * Mlev + 1), cells, idx


# D1: exact folded flux, constant horizontal rate kh, arbitrary (random, asymmetric) vertical rates
worst = 0.0
for Mlev in (1, 2, 3, 5):
    kh = 0.8
    up = {(i, j): rng.uniform(0.2, 3) for i in range(-Mlev, Mlev + 1) for j in range(Mlev + 1)}
    dn = {(i, j): rng.uniform(0.2, 3) for i in range(-Mlev, Mlev + 1) for j in range(Mlev + 1)}
    Gl, Pl, cells, idx = lattice(Mlev, lambda i, j: kh, lambda i, j: up[i, j], lambda i, j: dn[i, j])
    for trial in range(5):
        rho = rng.normal(size=len(cells))
        p = Pl @ rho
        col = lambda i: p[i + Mlev]
        F = {}
        for i in range(-Mlev, Mlev):
            if i >= 0:
                F[i] = kh * (col(i) - rho[idx[i, i]] - col(i + 1))
            else:
                F[i] = kh * (col(i) - col(i + 1) + rho[idx[i + 1, abs(i + 1)]])
        pred = np.array([F.get(i - 1, 0.0) - F.get(i, 0.0) for i in range(-Mlev, Mlev + 1)])
        worst = max(worst, abs(Pl @ Gl @ rho - pred).max())
report("D1 exact folded flux: flux(i -> i+1) = kh (p_i - p_{i+1} - side content of the longer column)",
       worst < 1e-12, f"worst {worst:.1e}")


def side_cells(cells):
    return [k for k, (i, j) in enumerate(cells) if j == abs(i)]


# D2: hidden directions that leave the side cells empty are invisible to the fold, whatever the vertical rates
worst_off, min_on = 0.0, np.inf
for Mlev in (2, 3, 4):
    Gl, Pl, cells, idx = lattice(Mlev, lambda i, j: 1.0, lambda i, j: rng.uniform(.2, 3),
                                 lambda i, j: rng.uniform(.2, 3))
    side = set(side_cells(cells))
    for i in range(-Mlev, Mlev + 1):
        ks = [k for k, (ii, j) in enumerate(cells) if ii == i]
        non = [k for k in ks if k not in side]
        sd = [k for k in ks if k in side]
        for u in range(len(non) - 1):
            v = np.zeros(len(cells)); v[non[u]] = 1; v[non[u + 1]] = -1
            worst_off = max(worst_off, abs(Pl @ Gl @ v).max())
        if non and sd:
            v = np.zeros(len(cells)); v[sd[0]] = 1; v[non[0]] = -1
            min_on = min(min_on, abs(Pl @ Gl @ v).max())
report("D2 a hidden rearrangement away from the side does not change the folded rate at that instant",
       worst_off < 1e-12, f"worst {worst_off:.1e} (it is seen later, once column motion brings it to the side: K1)")
report("D2 a hidden rearrangement that moves side content is always seen", min_on > 0.1, f"smallest {min_on:.2f}")

# D3: control. The cylinder (all columns full length): autonomous for any vertical rates and any
# column-to-column horizontal rates, as long as the horizontal rate does not depend on depth.
worst_cyl, min_cyl_dep, min_cone = 0.0, np.inf, np.inf
for trial in range(10):
    Mlev = 3
    khi = {i: rng.uniform(0.2, 2) for i in range(-Mlev, Mlev + 1)}
    Gc, Pc, cells, idx = lattice(Mlev, lambda i, j: khi[i], lambda i, j: rng.uniform(.1, 4),
                                 lambda i, j: rng.uniform(.1, 4), flat=True)
    worst_cyl = max(worst_cyl, abs(Pc @ Gc @ null_space(Pc)).max())
    khij = {(i, j): rng.uniform(0.2, 2) for i in range(-Mlev, Mlev + 1) for j in range(Mlev + 1)}
    Gc2, Pc2, _, _ = lattice(Mlev, lambda i, j: khij[i, j], lambda i, j: rng.uniform(.1, 4),
                             lambda i, j: rng.uniform(.1, 4), flat=True)
    min_cyl_dep = min(min_cyl_dep, abs(Pc2 @ Gc2 @ null_space(Pc2)).max())
    for Mc in (1, 2, 3, 4, 5):
        khij = {(i, j): rng.uniform(0.2, 2) for i in range(-Mc, Mc + 1) for j in range(Mc + 1)}
        Gk, Pk, _, _ = lattice(Mc, lambda i, j: khij[i, j], lambda i, j: rng.uniform(.1, 4),
                               lambda i, j: rng.uniform(.1, 4))
        min_cone = min(min_cone, abs(Pk @ Gk @ null_space(Pk)).max())
report("D3 cylinder with depth-independent horizontal rates: the fold is exactly autonomous", worst_cyl < 1e-12,
       f"|P G| on ker P: {worst_cyl:.1e}")
report("D3 cylinder whose horizontal rate depends on depth: not autonomous", min_cyl_dep > 1e-3,
       f"smallest {min_cyl_dep:.2f}")
report("D3 cone, any positive rates (depth-dependent too), M = 1..5: never autonomous", min_cone > 1e-3,
       f"smallest {min_cone:.2f}")
# D4 (added after the adversarial check): the Rogers-Pitman obstruction needs column motion that can reach the
# side cell. With motion along the column only toward the base (or none), the base-cell lift is preserved.
worst_rp = 0.0
for dn_rate in (0.0, 1.7):
    Gd, Pd, cells, idx = lattice(3, lambda i, j: 1.0, lambda i, j: dn_rate, lambda i, j: 0.0)
    Rb = np.zeros((len(cells), 7))
    for i in range(-3, 4):
        Rb[idx[i, 3], i + 3] = 1.0
    worst_rp = max(worst_rp, abs(Gd @ Rb - Rb @ (Pd @ Gd @ Rb)).max())
report("D4 planted ('no lift is ever preserved, whatever the column motion') is rejected: base-cell lift preserved",
       worst_rp < 1e-12, f"|G R - R Gbar| = {worst_rp:.1e} with motion only toward the base")

print("== E. The four-cell cone (M = 1): exact eliminated-variable law")
kh, kv = 0.9, 2.3
G4, P4, cells4, idx4 = lattice(1, lambda i, j: kh, lambda i, j: kv, lambda i, j: kv)
pi4 = np.full(4, 0.25)
R4 = lift(P4, pi4)
Q, Gb, N, M_, H = parts(G4, P4, R4)
Gbar_pred = kh * np.array([[-1, .5, 0], [1, -1, 1], [0, .5, -1]])
cvec = kh * np.array([-1., 2, -1])
dvec = -(kh / 2) * np.array([1., -1, 1])
Gam = 2 * kv + kh
wk = max(abs(N @ expm(H * s) @ M_ - np.outer(cvec, dvec) * np.exp(-Gam * s)).max() for s in (0, .1, .5, 2))
rho0 = rng.uniform(0, 1, 4); rho0 /= rho0.sum()
theta0 = rho0[idx4[0, 0]] - (rho0[idx4[0, 0]] + rho0[idx4[0, 1]]) / 2
wf = max(abs(N @ expm(H * t) @ Q @ rho0 - cvec * theta0 * np.exp(-Gam * t)).max() for t in (0, .1, .5, 2))
report("E1 drift: Fick-Jacobs on the lattice (the two-cell column spreads its content evenly)",
       abs(Gb - Gbar_pred).max() < 1e-12, "")
report("E2 kernel K(s) = c d^T exp(-(2 kv + kh) s), rank one", wk < 1e-12, f"worst {wk:.1e}")
report("E3 unresolved-initial term = c theta0 exp(-(2 kv + kh) t), theta0 = apex excess", wf < 1e-12,
       f"worst {wf:.1e}")
okw, _, _ = weighted_psd(np.outer(cvec, dvec), P4 @ pi4)
report("E4 the kernel is weighted-symmetric and non-negative (B3 on the smallest cone)", okw, "")

print("== F. Two layers on a ring: which differences make memory")


def two_layer_ring(Ncol, D1, D2, al, be):
    nn = 2 * Ncol
    Gr = np.zeros((nn, nn))

    def rate(s, t, r):
        Gr[t, s] += r
        Gr[s, s] -= r
    for j in range(Ncol):
        for lay, D in ((0, D1), (1, D2)):
            rate(2 * j + lay, 2 * ((j + 1) % Ncol) + lay, D)
            rate(2 * ((j + 1) % Ncol) + lay, 2 * j + lay, D)
        rate(2 * j, 2 * j + 1, al)
        rate(2 * j + 1, 2 * j, be)
    return Gr, fold_matrix(np.repeat(np.arange(Ncol), 2), Ncol)


Ncol = 7
D1, D2, al, be = 1.3, 0.4, 0.8, 2.1
Gr, Pr = two_layer_ring(Ncol, D1, D2, al, be)
p1, p2 = be / (al + be), al / (al + be)
pir = np.tile([p1, p2], Ncol) / Ncol
Rr = lift(Pr, pir)
Q, Gb, N, M_, H = parts(Gr, Pr, Rr)
Dbar, Dtil, Dl = p1 * D1 + p2 * D2, p2 * D1 + p1 * D2, D1 - D2
worst = 0.0
for k in range(Ncol):
    v = np.exp(2j * np.pi * k * np.arange(Ncol) / Ncol)
    lam = 2 - 2 * np.cos(2 * np.pi * k / Ncol)
    worst = max(worst, abs(Gb @ v + lam * Dbar * v).max())
    for s in (0, .3, 1.5):
        Kv = N @ expm(H * s) @ M_ @ v
        pred = lam ** 2 * p1 * p2 * Dl ** 2 * np.exp(-(al + be + lam * Dtil) * s) * v
        worst = max(worst, abs(Kv - pred).max())
report("F1 drift = mean diffusivity; kernel per wave = lam^2 p1 p2 (D1 - D2)^2 exp(-(a + b + lam Dtil) s)",
       worst < 1e-12, f"worst {worst:.1e}")
Gr2, Pr2 = two_layer_ring(Ncol, 1.1, 1.1, 0.3, 4.0)
report("F2 equal layer diffusivities, unequal exchange rates (0.3 vs 4.0): exactly autonomous",
       abs(Pr2 @ Gr2 @ null_space(Pr2)).max() < 1e-12, "")
K0 = null_space(Pr)
Nk, Hk = Pr @ Gr @ K0, K0.T @ (np.eye(2 * Ncol) - Rr @ Pr) @ Gr @ K0
Hs = Hk / np.abs(Hk).max()
obs = np.vstack([Nk @ np.linalg.matrix_power(Hs, j) for j in range(Hk.shape[0])])
rk = np.linalg.matrix_rank(obs)
report("F3 minimal completion: Ncol - 1 hidden numbers (the summed layer imbalance is never seen)",
       rk == Ncol - 1, f"observable hidden dimension {rk} of {K0.shape[1]}")

print("PART A-F:", "ALL PASS" if ok_all else "SOMETHING FAILED")

print("== G. Fast mixing along the columns: what is absorbable and what is genuine memory")


def cone_AB(Mlev, kh, kv):
    GA, Pl, cells, idx = lattice(Mlev, lambda i, j: 0.0, lambda i, j: kv, lambda i, j: kv)
    GB, _, _, _ = lattice(Mlev, lambda i, j: kh, lambda i, j: 0.0, lambda i, j: 0.0)
    return GA, GB, Pl, cells, idx


def gpath(Nc):
    """Pseudo-inverse of the unit-rate path Laplacian on Nc cells, at an end cell."""
    return (Nc - 1) * (2 * Nc - 1) / (6 * Nc)


def kubo_pred(Mlev, kh, kv):
    """First-order correction predicted link by link: the side cell of each longer column holds back
    kh/kv * gpath(N) * (outward concentration step), which reduces the flux across that link."""
    L = {i: Mlev - abs(i) + 1 for i in range(-Mlev, Mlev + 1)}
    C1p = np.zeros((2 * Mlev + 1, 2 * Mlev + 1))
    for k in range(-Mlev, Mlev + 1):
        if abs(k) == Mlev:
            continue
        outer = [k + 1, k - 1] if k == 0 else [k + int(np.sign(k))]
        gvec = np.zeros(2 * Mlev + 1)
        for o in outer:
            gvec[o + Mlev] += 1 / L[o]
            gvec[k + Mlev] -= 1 / L[k]
        g = kh * kh / kv * gpath(L[k])
        for o in outer:
            C1p[o + Mlev] += g * gvec
            C1p[k + Mlev] -= g * gvec
    return C1p


def slope(xs, ys):
    return np.polyfit(np.log(xs), np.log(ys), 1)[0]


Mlev = 3
worst = 0.0
for kv in (0.7, 3.0, 11.0):
    GA, GB, Pl, cells, idx = cone_AB(Mlev, 1.0, kv)
    nn = len(cells)
    Rl = lift(Pl, np.full(nn, 1 / nn))
    Ql = np.eye(nn) - Rl @ Pl
    C1 = Pl @ GB @ Ql @ hidden_inverse(Ql @ GA @ Ql, Pl) @ Ql @ GB @ Rl
    worst = max(worst, abs(C1 - kubo_pred(Mlev, 1.0, kv)).max())
report("G1 first-order (Kubo) correction on the lattice cone: per-link factor 1 - (kh/kv)(2N - 1)/(6N) off the "
       "axis; the apex column's two links share one side cell", worst < 1e-12, f"worst {worst:.1e}")
# the apex column: a symmetric step is corrected twice as strongly, an antisymmetric one not at all
GA, GB, Pl, cells, idx = cone_AB(1, 1.0, 1.0)
Rl = lift(Pl, np.full(4, .25))
Ql = np.eye(4) - Rl @ Pl
C1 = Pl @ GB @ Ql @ hidden_inverse(Ql @ GA @ Ql, Pl) @ Ql @ GB @ Rl
Gb = Pl @ GB @ Rl
rat = []
for c in (np.array([0., 1, 0]), np.array([-1., 0, 1])):
    p = c * np.array([1, 2, 1])
    rat.append((C1 @ p)[2] / (Gb @ p)[2] if abs((Gb @ p)[2]) > 1e-12 else 0.0)
report("G1b four-cell cone: correction/base flux = -1/2 for a symmetric step and 0 for an antisymmetric one "
       "(planted per-link -1/4 rejected)", abs(rat[0] + 0.5) < 1e-12 and abs(rat[1]) < 1e-12,
       f"{rat[0]:+.4f}, {rat[1]:+.4f} at kh = kv")

kvs = np.array([50, 100, 200, 400, 800.0])
E1, E2, SL, SH, SHsize, DS, DN, DA, gaps = [], [], [], [], [], [], [], [], []
for kv in kvs:
    GA, GB, Pl, cells, idx = cone_AB(Mlev, 1.0, kv)
    G = GA + GB
    nn, mm = len(cells), Pl.shape[0]
    Rl = lift(Pl, np.full(nn, 1 / nn))
    Ql = np.eye(nn) - Rl @ Pl
    w, V = np.linalg.eigh(G)
    order = np.argsort(-w)
    Vs = V[:, order[:mm]]
    gaps.append((-w[order[mm - 1]], -w[order[mm]]))
    Ls = Pl @ G @ Vs @ np.linalg.inv(Pl @ Vs)
    Gb = Pl @ GB @ Rl
    Hinv = hidden_inverse(Ql @ GA @ Ql, Pl)
    C1 = Pl @ GB @ Ql @ Hinv @ Ql @ GB @ Rl
    E1.append(abs(Ls - Gb).max())
    E2.append(abs(Ls - Gb - C1).max())
    Ps = Vs @ Vs.T
    SL.append(abs(Pl @ Ps @ Rl - np.eye(mm)).max())
    q = null_space(Pl) @ np.linspace(1, -1, nn - mm)
    pred = Pl @ GB @ Hinv @ q
    SH.append(abs(Pl @ Ps @ q - pred).max())
    SHsize.append(abs(pred).max())
    ts = np.linspace(0, 12, 49)
    DS.append(max(abs(Pl @ expm(t * G) @ Rl - expm(t * Ls)).max() for t in ts))
    DN.append(max(abs(Pl @ expm(t * G) @ Rl - expm(t * Gb)).max() for t in ts))
    Sslip = Pl @ Ps @ Rl
    T0 = 10 / gaps[-1][1]
    DA.append(max(abs(Pl @ expm(t * G) @ Rl - expm(t * Ls) @ Sslip).max() for t in ts if t >= T0))
report("G2 the spectrum splits, and the split widens in proportion to kv",
       gaps[0][1] > 5 * gaps[0][0] and abs(slope(kvs, [b for a, b in gaps]) - 1) < 0.02,
       f"at kv = 50: slow <= {gaps[0][0]:.2f}, fast >= {gaps[0][1]:.1f}; at kv = 800: fast >= {gaps[-1][1]:.0f}")
report("G3 exact slow generator - naive averaged drift ~ 1/kv", abs(slope(kvs, E1) + 1) < 0.1,
       f"slope {slope(kvs, E1):.2f}")
report("G3 exact slow generator - (averaged drift + Kubo correction) ~ 1/kv^2", abs(slope(kvs, E2) + 2) < 0.15,
       f"slope {slope(kvs, E2):.2f}")
report("G4 column-equilibrated start: initial slip ~ 1/kv^2", abs(slope(kvs, SL) + 2) < 0.15,
       f"slope {slope(kvs, SL):.2f}")
report("G4 hidden start: slip = P B (-A_hidden)^{-1} q to within ~ 1/kv^2, the slip itself ~ 1/kv",
       abs(slope(kvs, SH) + 2) < 0.2 and abs(slope(kvs, SHsize) + 1) < 0.05,
       f"error slope {slope(kvs, SH):.2f}, size slope {slope(kvs, SHsize):.2f}")
report("G5 for all times, folded law - exact slow law from the unshifted start ~ 1/kv^2",
       abs(slope(kvs, DS) + 2) < 0.15, f"slope {slope(kvs, DS):.2f}; at kv = 800: {DS[-1]:.1e}")
report("G6 that gap is all initial slip: from the slipped start, after 10 fast relaxation times the gap is negligible",
       max(DA) < 1e-8, f"largest {max(DA):.1e} (at kv = 50: {DA[0]:.1e}; at kv = 800: {DA[-1]:.1e})")
report("G5 for all times, folded law - naive averaged law ~ 1/kv (apparent memory, absorbable)",
       abs(slope(kvs, DN) + 1) < 0.1, f"slope {slope(kvs, DN):.2f}; at kv = 800: {DN[-1]:.1e}")

print("== H. Memory as information: I(future ; past | present)")


def chi2(p, q):
    return float(((p - q) ** 2 / q).sum())


def info_factors(G, P, pi, h):
    """Per present column b: I_chi2(X0 ; Z1 | b) and I_chi2(Z_-1 ; X0 | b); and the stationary weights."""
    Ph = expm(h * G)
    Pbar = P @ Ph
    m_ = P.shape[0]
    pib = P @ pi
    fin, fout = np.zeros(m_), np.zeros(m_)
    for b in range(m_):
        mu = P[b] * pi / pib[b]
        mix = Pbar @ mu
        fin[b] = sum(mu[x] * chi2(Pbar[:, x], mix) for x in range(len(pi)) if mu[x] > 0)
        tot = 0.0
        for a in range(m_):
            v = P[b] * (Ph @ (P[a] * pi))
            pab = v.sum()
            if pab > 0:
                sup = mu > 0
                tot += (pab / pib[b]) * chi2(v[sup] / pab, mu[sup])
        fout[b] = tot
    return fin, fout, pib


def joint_k(G, P, pi, h, k):
    """Stationary joint law of (Z_0, ..., Z_{k-1}) sampled every h, as an array of shape (m,)*k."""
    Ph = expm(h * G)
    m_ = P.shape[0]
    vecs = {(a,): P[a] * pi for a in range(m_)}
    for _ in range(k - 1):
        new = {}
        for key, v in vecs.items():
            w = Ph @ v
            for c in range(m_):
                new[key + (c,)] = P[c] * w
        vecs = new
    J = np.zeros((m_,) * k)
    for key, v in vecs.items():
        J[key] = v.sum()
    return J


def cmi_windows(J, npast, nfut):
    """I(future ; past | present) for J over (past..., present, future...)."""
    m_ = J.shape[0]
    return cmi3(J.reshape(m_ ** npast, m_, m_ ** nfut))


for Mlev in (1, 2):
    kvs_h = np.array([8, 16, 32, 64, 128, 256.0])
    C, Bd, FI, FO = [], [], [], []
    for kv in kvs_h:
        Gl, Pl, cells, idx = lattice(Mlev, lambda i, j: 1.0, lambda i, j: kv, lambda i, j: kv)
        pil = np.full(len(cells), 1 / len(cells))
        C.append(cmi3(joint3(Gl, Pl, pil, 1.0)))
        fin, fout, pib = info_factors(Gl, Pl, pil, 1.0)
        Bd.append(float((pib * fin * fout).sum()))
        FI.append(float((pib * fin).sum()))
        FO.append(float((pib * fout).sum()))
    C, Bd = np.array(C), np.array(Bd)
    report(f"H1 cone M = {Mlev}: CMI > 0 at every vertical rate (reversible, never autonomous)", C.min() > 0,
           f"smallest {C.min():.1e}")
    report(f"H2b cone M = {Mlev}: reversible, so what the past leaves in the hidden state = what it tells the future",
           abs(np.array(FI) - np.array(FO)).max() < 1e-12 * max(FI), "")
    report(f"H2 cone M = {Mlev}: CMI <= sum_b pi(b) Ichi2(past ; hidden | b) Ichi2(hidden ; future | b)",
           bool(np.all(C <= Bd * (1 + 1e-9))), f"ratio CMI/bound at kv = 256: {C[-1] / Bd[-1]:.2f}")
    report(f"H3 cone M = {Mlev}: each factor ~ kv^-2, the CMI ~ kv^-4",
           abs(slope(kvs_h[-3:], FI[-3:]) + 2) < 0.15 and abs(slope(kvs_h[-3:], FO[-3:]) + 2) < 0.15
           and abs(slope(kvs_h[-3:], C[-3:]) + 4) < 0.25,
           f"slopes: in {slope(kvs_h[-3:], FI[-3:]):.2f}, out {slope(kvs_h[-3:], FO[-3:]):.2f}, "
           f"CMI {slope(kvs_h[-3:], C[-3:]):.2f}; CMI at kv = 8: {C[0]:.1e} nats")
C2, C1s, kv2 = [], [], np.array([16, 32, 64, 128.0])
for kv in kv2:
    Gl, Pl, cells, idx = lattice(1, lambda i, j: 1.0, lambda i, j: kv, lambda i, j: kv)
    C2.append(cmi_windows(joint_k(Gl, Pl, np.full(4, .25), 1.0, 5), 2, 2))
    C1s.append(cmi3(joint3(Gl, Pl, np.full(4, .25), 1.0)))
rel = max(abs(a / b - 1) for a, b in zip(C2, C1s))
Gl, Pl, cells, idx = lattice(1, lambda i, j: 1.0, lambda i, j: 0.5, lambda i, j: 0.5)
c2s, c1s = cmi_windows(joint_k(Gl, Pl, np.full(4, .25), 0.3, 5), 2, 2), cmi3(joint3(Gl, Pl, np.full(4, .25), 0.3))
report("H4 four-cell cone: two past + two future steps add nothing measurable at these rates (memory < one step)",
       rel < 1e-5 and c2s > 1.01 * c1s,
       f"largest relative gap to the one-step value {rel:.1e}; at kv = 0.5, h = 0.3 they differ ({c2s:.2e} vs {c1s:.2e})")

print("== I. What the memory cannot tell apart: a branched and an unbranched column")
pi_c = np.array([0.4, 0.35, 0.25])
Cc = np.zeros((3, 3))
Cc[0, 1] = Cc[1, 0] = 0.9
Cc[0, 2] = Cc[2, 0] = 0.4
A_star = Cc / pi_c[None, :]
np.fill_diagonal(A_star, 0)
A_star = A_star - np.diag(A_star.sum(0))
S = np.diag(1 / np.sqrt(pi_c)) @ A_star @ np.diag(np.sqrt(pi_c))
S = (S + S.T) / 2
qv = [np.eye(3)[0]]
al, be = [], []
for k in range(3):
    w_ = S @ qv[k]
    al.append(qv[k] @ w_)
    w_ = w_ - al[k] * qv[k] - (be[k - 1] * qv[k - 1] if k > 0 else 0)
    if k < 2:
        be.append(np.linalg.norm(w_))
        qv.append(w_ / be[k])
T = np.diag(al) + np.diag(be, 1) + np.diag(be, -1)
ev, EV = np.linalg.eigh(T)
v0 = EV[:, np.argmax(ev)]
v0 = v0 * np.sign(v0[0])
pi_p = v0 ** 2
A_path = np.diag(v0) @ T @ np.diag(1 / v0)
gen_ok = abs(A_path.sum(0)).max() < 1e-12 and (A_path - np.diag(np.diag(A_path))).min() > -1e-12
report("I1 the Lanczos column is a genuine reversible chain, a path t - u1 - u2 (t not joined to u2)",
       gen_ok and abs(A_path[2, 0]) < 1e-12 and abs(pi_p[0] - pi_c[0]) < 1e-12,
       f"path weights {np.round(pi_p, 4)} vs star weights {pi_c}")


def three_columns(Acol, picol, kh):
    Gf = np.zeros((9, 9))
    for z in range(3):
        Gf[3 * z:3 * z + 3, 3 * z:3 * z + 3] = Acol
    for z in range(2):
        s_, t_ = 3 * z, 3 * (z + 1)
        Gf[t_, s_] += kh; Gf[s_, s_] -= kh
        Gf[s_, t_] += kh; Gf[t_, t_] -= kh
    return Gf, np.tile(picol, 3) / 3


Gs, pis = three_columns(A_star, pi_c, 0.8)
Gp_, pip = three_columns(A_path, pi_p, 0.8)
P9 = fold_matrix(np.repeat(np.arange(3), 3), 3)
Js, Jp = joint_k(Gs, P9, pis, 0.6, 5), joint_k(Gp_, P9, pip, 0.6, 5)
tf = max(abs(P9 @ np.linalg.solve(z * np.eye(9) - Gs, lift(P9, pis))
             - P9 @ np.linalg.solve(z * np.eye(9) - Gp_, lift(P9, pip))).max() for z in (0.5, 1 + 1j, 3.0))
report("I2 branched vs unbranched columns: identical stationary folded process (all 5-time laws)",
       abs(Js - Jp).max() < 1e-13,
       f"largest difference {abs(Js - Jp).max():.1e}; CMI {cmi3(joint3(Gs, P9, pis, .6)):.1e} (memory present)")
report("I3 and identical folded dynamics from every column-equilibrated start (transfer functions)", tf < 1e-12,
       f"largest difference {tf:.1e}")
report("I4 the two hidden graphs differ: the visible cell has two hidden neighbours in one, one in the other",
       A_star[1, 0] > 0 and A_star[2, 0] > 0 and A_path[1, 0] > 0 and abs(A_path[2, 0]) < 1e-12, "")

# I5 (added after the adversarial check): the memory kernel does not fix each column, nor the process law.


def path_from_measure(nu_t, rates):
    """Unbranched column t - u1 - ... whose spectral measure at t is nu_t*delta_0 + equal weights at -rates."""
    lam_ = np.r_[0.0, -np.asarray(rates, float)]
    wts_ = np.r_[nu_t, np.full(len(rates), (1 - nu_t) / len(rates))]
    Dm = np.diag(lam_)
    Qs, al_, be_ = [np.sqrt(wts_)], [], []
    for k in range(len(lam_)):
        w_ = Dm @ Qs[k]
        al_.append(Qs[k] @ w_)
        for qq in Qs:
            w_ = w_ - (qq @ w_) * qq
        if k < len(lam_) - 1:
            be_.append(np.linalg.norm(w_))
            Qs.append(w_ / be_[k])
    T_ = np.diag(al_) + np.diag(be_, 1) + np.diag(be_, -1)
    ev_, EV_ = np.linalg.eigh(T_)
    v_ = EV_[:, np.argmax(ev_)]
    v_ = v_ * np.sign(v_[0])
    return np.diag(v_) @ T_ @ np.diag(1 / v_), v_ ** 2


def two_columns(colA, colB, kh):
    (A1, p1_), (A2, p2_) = colA, colB
    n1, n2 = len(p1_), len(p2_)
    Gt = np.zeros((n1 + n2, n1 + n2))
    Gt[:n1, :n1], Gt[n1:, n1:] = A1, A2
    Gt[n1, 0] += kh; Gt[0, 0] -= kh; Gt[0, n1] += kh; Gt[n1, n1] -= kh
    pit = np.r_[p1_, p2_] / 2
    return Gt, fold_matrix(np.r_[np.zeros(n1, int), np.ones(n2, int)], 2), pit


sysS = [two_columns(path_from_measure(0.4, [1.3]), path_from_measure(0.4, [5.0]), 0.7),
        two_columns(path_from_measure(0.4, [1.3, 5.0]), path_from_measure(0.4, [1.3, 5.0]), 0.7)]
tfs = [[Pt @ np.linalg.solve(z * np.eye(len(pit)) - Gt, lift(Pt, pit)) for z in (0.3, 1.0, 2.5 + 1j)]
       for Gt, Pt, pit in sysS]
dtf = max(abs(a - b).max() for a, b in zip(*tfs))
J3s = [joint3(Gt, Pt, pit, 0.5) for Gt, Pt, pit in sysS]
report("I5 two columns with one hidden cell each (rates 1.3 and 5.0) vs two with two hidden cells each: same "
       "folded-density law, different path statistics", dtf < 1e-12 and abs(J3s[0] - J3s[1]).max() > 1e-4,
       f"transfer functions differ by {dtf:.1e}; three-time laws by {abs(J3s[0] - J3s[1]).max():.1e}; "
       f"CMI {cmi3(J3s[0]):.3e} vs {cmi3(J3s[1]):.3e}")

print("== J. The continuum column: constants and time scales")
worst = 0.0
for Nc in range(2, 61):
    Lp = np.diag(np.r_[1, 2 * np.ones(Nc - 2), 1]) - np.diag(np.ones(Nc - 1), 1) - np.diag(np.ones(Nc - 1), -1)
    worst = max(worst, abs(np.linalg.pinv(Lp)[0, 0] - gpath(Nc)) / gpath(Nc))
report("J1 endpoint Green value of an N-cell column = (N - 1)(2N - 1)/(6N) exactly, N = 2..60", worst < 1e-10,
       f"worst relative {worst:.1e}; per link at N = 60: {gpath(60) / 59:.4f} -> 1/3")
Nc = 300
Lp = np.diag(np.r_[1, 2 * np.ones(Nc - 2), 1]) - np.diag(np.ones(Nc - 1), 1) - np.diag(np.ones(Nc - 1), -1)
lam, U = np.linalg.eigh(Lp)
wts, lam1 = U[0, 1:] ** 2, lam[1:]
m1, m2 = (wts / lam1).sum(), (wts / lam1 ** 2).sum()
report("J2 first and second inverse moments of the endpoint spectral measure: N/3 and N^3/45",
       abs(m1 / (Nc / 3) - 1) < 0.01 and abs(m2 / (Nc ** 3 / 45) - 1) < 0.01,
       f"ratios {m1 / (Nc / 3):.4f}, {m2 / (Nc ** 3 / 45):.4f}")
ss = np.array([10, 20, 50, 100, 300.0])
Kend = np.array([(wts * np.exp(-lam1 * s)).sum() for s in ss])
rel = np.abs(Kend / (1 / np.sqrt(np.pi * ss) - 1 / Nc) - 1).max()
report("J3 short-lag kernel at the side = 1/sqrt(pi kv s) - 1/N (half-order), for 1 << kv s << N^2", rel < 0.02,
       f"worst relative {rel:.3f}")
report("J4 slowest hidden rate of an N-cell column * N^2 / pi^2 -> 1", abs(lam1[0] * Nc ** 2 / np.pi ** 2 - 1) < 1e-4,
       f"{lam1[0] * Nc ** 2 / np.pi ** 2:.6f}; one-pole rate matching both moments = "
       f"{m1 / m2 * Nc ** 2:.2f}/N^2 (15/N^2 in the limit)")

print("== K. How many hidden numbers the lattice cone's folded law can ever depend on")
for Mlev in (1, 2, 3, 4):
    Gl, Pl, cells, idx = lattice(Mlev, lambda i, j: 1.0, lambda i, j: 2.5, lambda i, j: 2.5)
    nn = len(cells)
    Rl = lift(Pl, np.full(nn, 1 / nn))
    K0 = null_space(Pl)
    Hk = K0.T @ (np.eye(nn) - Rl @ Pl) @ Gl @ K0
    Hs = Hk / np.abs(Hk).max()
    Nk = Pl @ Gl @ K0
    Mk = K0.T @ (np.eye(nn) - Rl @ Pl) @ Gl @ Rl
    obs = np.linalg.matrix_rank(np.vstack([Nk @ np.linalg.matrix_power(Hs, j) for j in range(K0.shape[1])]))
    ctr = np.linalg.matrix_rank(np.hstack([np.linalg.matrix_power(Hs, j) @ Mk for j in range(K0.shape[1])]))
    report(f"K1 cone M = {Mlev}: every hidden direction is both stirred by and seen in the folded density",
           obs == ctr == K0.shape[1], f"observable {obs}, reachable {ctr}, hidden {K0.shape[1]}")

print("ALL PASS (each planted error was caught)" if ok_all else "SOMETHING FAILED")

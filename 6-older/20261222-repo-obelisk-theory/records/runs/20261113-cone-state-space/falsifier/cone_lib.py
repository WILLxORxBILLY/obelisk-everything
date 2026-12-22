"""Falsifier library for tracker #203 (Gate 0, T1/T2). Agent-written 2026-11-13.

A direct transcription of the records' encoding, not a new law:
  theory/proofs/lean/Obelisk/TheWall.lean   nbRate, wallRate, halfRate, halfRate4, sqRate, fold
  theory/proofs/lean/Obelisk/RectangleSplit rectRate, coneRate, rowTot
  theory/proofs/lean/Obelisk/DriftDiffusion netFlow, flowStep, flowRun
  theory/proofs/lean/Obelisk/ConeSwitch     Place n = {(d, a) : a <= d}, coneA (tri)
  theory/proofs/lean/Obelisk/LandingKernel  dnL, acL, addArr, unit squares c0..c3
  theory/proofs/lean/Obelisk/OutAndBack     dnR, acR, Dt, cutP, cutQ, outBack (closed form)
  theory/proofs/lean/Obelisk/ConeFolds      pl k l = (max, min)
Rates are matrices R[x][y] = rate from x to y (Lean's `k x y`); netFlow(R,u)(i) =
sum_j (R[j][i] u_j - R[i][j] u_i), exactly as DriftDiffusion.netFlow. Exact arithmetic uses
fractions.Fraction; floats only for logarithms and matrix exponentials. Adopts nothing.
"""
from fractions import Fraction as F
import math
import numpy as np

# ---------------------------------------------------------------- places and indexing

def places(n):
    """ConeSwitch.Place n: pairs (d, a) with a <= d < n (d = down cell z.1.1, a = across z.1.2)."""
    return [(d, a) for d in range(n) for a in range(d + 1)]


def index(n):
    return {z: i for i, z in enumerate(places(n))}


def square(n):
    return [(i, j) for i in range(n) for j in range(n)]


def coneA(z):
    """ConeSwitch.coneA = tri: 1 below the surface row, 1/2 on it."""
    d, a = z
    return F(1) if a < d else F(1, 2)


def pl(i, j):
    return (max(i, j), min(i, j))

# ---------------------------------------------------------------- rates (Lean definitions)

def nbRate(p, q, n):
    """TheWall.nbRate p q: from i to i+1 at p i, from i+1 back to i at q i."""
    R = [[F(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            v = F(0)
            if j == i + 1:
                v += p[i]
            if i == j + 1:
                v += q[j]
            R[i][j] = v
    return R


def rectRate(kI, kJ, x, y):
    """RectangleSplit.rectRate kI kJ x y."""
    v = F(0)
    if x[1] == y[1]:
        v += kI[x[0]][y[0]]
    if x[0] == y[0]:
        v += kJ[x[1]][y[1]]
    return v


def wallRate(pD, qD, pA, qA, n):
    """TheWall.wallRate = coneRate (nbRate pD qD) (nbRate pA qA): whole cells."""
    kD, kA = nbRate(pD, qD, n), nbRate(pA, qA, n)
    P = places(n)
    return [[rectRate(kD, kA, x, y) for y in P] for x in P]


def halfRate4(pD, qD, pA, qA, n):
    """TheWall.halfRate4: wallRate / coneA x (half cells, two profiles)."""
    W = wallRate(pD, qD, pA, qA, n)
    P = places(n)
    return [[W[ix][iy] / coneA(x) for iy, _ in enumerate(P)] for ix, x in enumerate(P)]


def halfRate(p, q, n):
    """TheWall.halfRate p q = wallRate p q p q / coneA x (item 5's law)."""
    return halfRate4(p, q, p, q, n)


def sqRate(p, q, n):
    """TheWall.sqRate = rectRate (nbRate p q) (nbRate p q) on the full square."""
    k = nbRate(p, q, n)
    S = square(n)
    return [[rectRate(k, k, x, y) for y in S] for x in S]


def coneRestrict(Rsq, n):
    """The square's rates restricted to the places of the triangle (RectangleSplit.coneRate)."""
    S = {z: i for i, z in enumerate(square(n))}
    P = places(n)
    return [[Rsq[S[x]][S[y]] for y in P] for x in P]

# ---------------------------------------------------------------- law (Lean definitions)

def netFlow(R, u):
    N = len(u)
    return [sum((R[j][i] * u[j] - R[i][j] * u[i] for j in range(N)), F(0)) for i in range(N)]


def flowStep(tau, R, u):
    nf = netFlow(R, u)
    return [u[i] + tau * nf[i] for i in range(len(u))]


def generator(R):
    """Matrix M with du/dt = M u for du/dt = netFlow(R, u)."""
    N = len(R)
    M = [[F(0)] * N for _ in range(N)]
    for i in range(N):
        for j in range(N):
            if i != j:
                M[i][j] += R[j][i]
                M[i][i] -= R[i][j]
    return M


def to_np(M):
    return np.array([[float(x) for x in row] for row in M])

# ---------------------------------------------------------------- fold, readings, arrivals

def fold(v, n):
    """TheWall.fold: surface amount stays on its diagonal cell; others split evenly to mirror."""
    I = index(n)
    U = {}
    for (i, j) in square(n):
        x = v[I[pl(i, j)]]
        U[(i, j)] = x if i == j else x / 2
    return [U[z] for z in square(n)]


def unfold_inv(U, n):
    """A pattern whose fold is the symmetric U (TheWall.fold_surj_symm)."""
    S = {z: i for i, z in enumerate(square(n))}
    return [U[S[(d, a)]] if d == a else 2 * U[S[(d, a)]] for (d, a) in places(n)]


def dnL(v, n):
    P = places(n)
    return [sum((v[i] for i, z in enumerate(P) if z[0] == k), F(0) if isinstance(v[0], F) else 0.0)
            for k in range(n)]


def acL(v, n):
    P = places(n)
    return [sum((v[i] for i, z in enumerate(P) if z[1] == k), F(0) if isinstance(v[0], F) else 0.0)
            for k in range(n)]


def addArr(v, n, p=F(1, 2)):
    D, A = dnL(v, n), acL(v, n)
    return [p * D[k] + (1 - p) * A[k] for k in range(n)]


def rowTot(U, n):
    return [sum(U[i * n + j] for j in range(n)) for i in range(n)]

# ---------------------------------------------------------------- unit squares (C-069)

def unit_squares(n):
    """LandingKernel.sq w for w = (a, b) in Place (n-2): corners c0=(a+1,b+1) +, c1=(a+2,b+1) -,
    c2=(a+2,b) +, c3=(a+1,b) -.  Wall square iff b == a (c0 is then the surface place of a+1)."""
    out = []
    for (a, b) in places(n - 2) if n >= 2 else []:
        c0, c1, c2, c3 = (a + 1, b + 1), (a + 2, b + 1), (a + 2, b), (a + 1, b)
        out.append(dict(w=(a, b), corners=(c0, c1, c2, c3), wall=(a == b)))
    return out


def diag_halfsquares(n):
    """The square's unit squares that straddle the diagonal, seen on the cone: corners
    (k,k), (k+1,k+1) with sign +, and (k+1,k) counted twice with sign - (its mirror (k,k+1)).
    These have no C-069 counterpart; they are what makes a cone product f(d)g(a) a square product
    after unfolding (f proportional to g)."""
    return [dict(k=k, plus=((k, k), (k + 1, k + 1)), minus=(k + 1, k)) for k in range(n - 1)]


def sq_lin(f, n, sqd):
    I = index(n)
    c0, c1, c2, c3 = sqd['corners']
    return f[I[c0]] - f[I[c1]] + f[I[c2]] - f[I[c3]]


def diag_lin(f, n, dd):
    I = index(n)
    (s0, s1), m = dd['plus'], dd['minus']
    return f[I[s0]] + f[I[s1]] - 2 * f[I[m]]

# ---------------------------------------------------------------- out and back (C-074)

def dnR(v, n):
    return dnL(v, n)


def acR(v, n):
    return acL(v, n)


def Dt(w, i):
    return sum((w[k] for k in range(len(w)) if i <= k), F(0) if isinstance(w[0], F) else 0.0)


def cutP(u, v, i):
    return Dt(u, i) - Dt(v, i + 1)


def cutQ(u, v, i):
    return Dt(u, i) - Dt(v, i)


def outBack(e, n):
    """OutAndBack.outBack via the closed form of C-074 item 6 (outBack_explicit)."""
    u, v = dnR(e, n), acR(e, n)
    res = []
    for (i, j) in places(n):
        val = u[i] * v[j] / cutP(u, v, j)
        for m in range(j + 1, i + 1):
            val *= cutQ(u, v, m) / cutP(u, v, m)
        res.append(val)
    return res


def ipf_cone(e, n, iters=20000, tol=1e-15):
    """Iterative proportional fitting on the region (floats), from the all-ones start; a check
    of the closed form, nothing more."""
    P = places(n)
    e = [float(x) for x in e]
    u = dnL(e, n)
    v = acL(e, n)
    al = [1.0] * n
    be = [1.0] * n
    for it in range(iters):
        for i in range(n):
            s = sum(be[a] for a in range(i + 1))
            al[i] = u[i] / s
        for j in range(n):
            s = sum(al[d] for d in range(j, n))
            be[j] = v[j] / s
        fit = [al[d] * be[a] for (d, a) in P]
        err = max(abs(x - y) for x, y in zip(dnL(fit, n), u))
        if err < tol:
            break
    return [al[d] * be[a] for (d, a) in P], it

# ---------------------------------------------------------------- information (floats, stable)

def phi(r):
    """(1+r) log(1+r) - r >= 0, accurate for small r."""
    if abs(r) < 1e-4:
        return r * r / 2 - r ** 3 / 6 + r ** 4 / 12 - r ** 5 / 20
    return (1 + r) * math.log1p(r) - r


def kl_terms(x, y):
    """sum_i [x_i log(x_i/y_i) - x_i + y_i] with x, y positive and equal totals: each term >= 0,
    no cancellation. x, y may be Fractions (then r = x/y - 1 is exact before conversion)."""
    s = 0.0
    for xi, yi in zip(x, y):
        if isinstance(xi, F):
            r = float(xi / yi - 1)
            s += float(yi) * phi(r)
        else:
            s += yi * phi(xi / yi - 1.0)
    return s


def mutual_info_sym(U, n):
    """Shared information of the normalised U (n x n flattened) with its marginal m:
    H = sum U log(U / (m m^T)). U is normalised here; exact if U is Fractions."""
    if isinstance(U[0], F):
        T = sum(U, F(0))
        Un = [x / T for x in U]
        m = rowTot(Un, n)
        mc = [sum(Un[i * n + j] for i in range(n)) for j in range(n)]
        Q = [m[i] * mc[j] for i in range(n) for j in range(n)]
        return kl_terms(Un, Q)
    U = np.asarray(U, dtype=float)
    Un = U / U.sum()
    M = Un.reshape(n, n)
    m = M.sum(axis=1)
    mc = M.sum(axis=0)
    Q = np.outer(m, mc).ravel()
    return float(sum(q * phi(x / q - 1.0) for x, q in zip(Un, Q)))


def H_unfold(v, n):
    return mutual_info_sym(fold(v, n) if isinstance(v[0], F) else fold_float(v, n), n)


def fold_float(v, n):
    I = index(n)
    return [v[I[pl(i, j)]] if i == j else v[I[pl(i, j)]] / 2 for (i, j) in square(n)]


def D_outback(v, n):
    """Relative entropy of the normalised pattern to its out-and-back (same total)."""
    if isinstance(v[0], F):
        T = sum(v, F(0))
        vn = [x / T for x in v]
        return kl_terms(vn, outBack(vn, n))
    vf = [float(x) for x in v]
    T = sum(vf)
    vn = [x / T for x in vf]
    return kl_terms(vn, outBack_float(vn, n))


def outBack_float(e, n):
    u, v = dnL(e, n), acL(e, n)
    res = []
    for (i, j) in places(n):
        val = u[i] * v[j] / cutP(u, v, j)
        for m in range(j + 1, i + 1):
            val *= cutQ(u, v, m) / cutP(u, v, m)
        res.append(val)
    return res

# ---------------------------------------------------------------- one-walker spectrum

def line_spectrum(p, q, n):
    """Eigen-decomposition of the one-line law nbRate p q (floats). Returns lam (ascending,
    lam[0] = 0), phi (right eigenfunctions of the rate matrix L, columns, normalised in L2(pi)),
    and pi (stationary law). L[i][j] = rate i -> j (i != j), L[i][i] = -out(i)."""
    R = nbRate(p, q, n)
    L = np.zeros((n, n))
    for i in range(n):
        for j in range(n):
            if i != j:
                L[i, j] = float(R[i][j])
        L[i, i] = -sum(float(R[i][j]) for j in range(n) if j != i)
    # stationary law of a birth-death chain: pi_{i+1}/pi_i = p_i / q_i
    pi = np.ones(n)
    for i in range(n - 1):
        pi[i + 1] = pi[i] * float(p[i]) / float(q[i])
    pi /= pi.sum()
    D = np.diag(np.sqrt(pi))
    Di = np.diag(1 / np.sqrt(pi))
    S = D @ L @ Di
    S = (S + S.T) / 2  # reversible: symmetric up to rounding
    w, V = np.linalg.eigh(S)
    order = np.argsort(-w)
    w = w[order]
    V = V[:, order]
    lam = -w
    phi_ = Di @ V  # right eigenfunctions, sum pi phi_a phi_b = delta
    if phi_[0, 0] < 0:
        phi_[:, 0] *= -1
    return lam, phi_, pi, L


def mode_coeffs(U, n, phi_):
    """c_ab = sum_ij U_ij phi_a(i) phi_b(j) for the normalised U; d_ab = c_ab - c_a0 c_0b."""
    M = np.asarray([float(x) for x in U]).reshape(n, n)
    M = M / M.sum()
    C = phi_.T @ M @ phi_
    Dd = C - np.outer(C[:, 0], C[0, :])
    return C, Dd


def predicted_H_rate(U, n, lam, phi_, rel=1e-9):
    """Late decay rate of H in continuous time: 2 min{lam_a + lam_b : d_ab != 0, a,b >= 1}."""
    C, Dd = mode_coeffs(U, n, phi_)
    scale = max(1e-300, np.abs(Dd[1:, 1:]).max())
    best = None
    for a in range(1, n):
        for b in range(1, n):
            if abs(Dd[a, b]) > rel * scale and abs(Dd[a, b]) > 1e-13:
                r = lam[a] + lam[b]
                if best is None or r < best[0]:
                    best = (r, a, b)
    if best is None:
        return None, None
    return 2 * best[0], (best[1], best[2])


def fit_rate(ts, Hs, lo=1e-14, hi=1e-7):
    """Least-squares slope of -log H against t over the window lo <= H <= hi."""
    pts = [(t, math.log(h)) for t, h in zip(ts, Hs) if lo <= h <= hi]
    if len(pts) < 5:
        return None, len(pts)
    t = np.array([a for a, _ in pts])
    y = np.array([b for _, b in pts])
    A = np.vstack([t, np.ones_like(t)]).T
    s, c = np.linalg.lstsq(A, y, rcond=None)[0]
    return -s, len(pts)

# ---------------------------------------------------------------- fast helpers

def sparse(R):
    """Nonzero rates as (from, to, rate) triples."""
    N = len(R)
    return [(i, j, R[i][j]) for i in range(N) for j in range(N) if i != j and R[i][j] != 0]


def netFlow_sparse(S, u):
    out = [u[0] * 0 for _ in u]
    for i, j, r in S:
        f = r * u[i]
        out[j] += f
        out[i] -= f
    return out


def step_sparse(tau, S, u):
    nf = netFlow_sparse(S, u)
    return [u[i] + tau * nf[i] for i in range(len(u))]


def phi_vec(r):
    r = np.asarray(r, dtype=float)
    small = np.abs(r) < 1e-4
    out = np.empty_like(r)
    rs = r[small]
    out[small] = rs * rs / 2 - rs ** 3 / 6 + rs ** 4 / 12 - rs ** 5 / 20
    rb = r[~small]
    with np.errstate(invalid='ignore', divide='ignore'):
        out[~small] = (1 + rb) * np.log1p(rb) - rb
    return out


def fold_matrix(n):
    """Linear map (n*n x N) taking a cone pattern to its unfolding."""
    I = index(n)
    A = np.zeros((n * n, len(I)))
    for s, (i, j) in enumerate(square(n)):
        A[s, I[pl(i, j)]] = 1.0 if i == j else 0.5
    return A


def H_from_U(Uflat, n):
    """Float shared information of the normalised unfolding (stable, termwise >= 0).
    Returns nan if any entry is not positive."""
    U = np.asarray(Uflat, dtype=float)
    if np.any(U <= 0):
        return float('nan')
    U = U / U.sum()
    M = U.reshape(n, n)
    m = M.sum(axis=1)
    mc = M.sum(axis=0)
    Q = np.outer(m, mc)
    r = (M - Q) / Q
    return float((Q * phi_vec(r)).sum())


def predicted_H_factor_discrete(U, n, lam, phi_, tau, rel=1e-9):
    """Records' step v + tau*netFlow on the square: the dependence in mode (a, b) is
    c_ab (1 - tau(lam_a + lam_b))^t - c_a0 c_0b ((1 - tau lam_a)(1 - tau lam_b))^t exactly.
    Returns the late per-step factor of H (rho^2) and the mode that sets it."""
    C, Dd = mode_coeffs(U, n, phi_)
    scale = max(1e-300, np.abs(C[1:, 1:]).max(), np.abs(np.outer(C[:, 0], C[0, :])[1:, 1:]).max())
    best = (0.0, None)
    for a in range(1, n):
        for b in range(1, n):
            mu = 1 - tau * (lam[a] + lam[b])
            nu = (1 - tau * lam[a]) * (1 - tau * lam[b])
            cab = C[a, b]
            pab = C[a, 0] * C[0, b]
            for amp, fac, kind in [(cab, mu, 'U'), (pab, nu, 'mm')]:
                if abs(amp) > rel * scale and abs(amp) > 1e-13 and abs(fac) > best[0] + 1e-15:
                    best = (abs(fac), (a, b, kind))
    return best[0] ** 2, best[1]

"""Statement F3: what forecasting costs when no state is asked for (an encoding), accuracy per unit amount.

tracker #226 (third part).  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts
nothing.  Exact integer arithmetic where marked "exact"; everything else floating point.

F3 (a).  For a chain on the depths -N..N that moves one depth at a time, the outside's amount at time t from a unit
amount at depth x never decreases with x, and the inside's never increases.  So the outside's amount is a fixed
mixture (weights not negative, adding up to at most one) of the cumulative amounts C_j = "how much sits at depth j or
beyond".
F3 (b).  Hence readings that give every C_j within eps for every unit amount give both side amounts within eps at
every time, for every such law.  The table "is x at least j" splits over the dyadic intervals; random signs on those
intervals give such readings, and Hoeffding's inequality says how many are enough.
F3 (c).  For a law with steady transport toward the surface row and small returns, the table (time between two
crossings, starting depth) contains, after taking differences of neighbouring columns, a table close to the identity;
a table close to the identity of size p has rank at least (3/4) log2 p - 2 (two lemmas, checked here on examples).
F3 (e).  The two amounts are, at every time, a mixture of damped oscillations exp(R2 t (e^{i theta} - 1)), with a
weight D_x(theta) bounded by V / |sin(theta/2)|, V <= 1 + sqrt(share of the side at rest / share of the surface row).
Sampling the angles gives a state that runs by itself, with rates that do not grow.

Run:  python -B check_encoding.py
"""
import math
import sys
from math import comb

import numpy as np
from scipy.linalg import expm
from scipy.stats import poisson

from finite import Tally, chain, readings, trajectories


# ---- (a) order is kept -------------------------------------------------------------------------------------------

def random_one_step_chain(N, rng):
    u = lambda: float(rng.uniform(0.2, 3.0))
    d = lambda: {m: u() for m in range(1, N + 1)}
    return chain(N, d(), d(), d(), d(), u(), u())


def mixture_weights(y):
    """y[x], x = -N..N, not decreasing, values in [0, 1].  Weights w[j] >= 0 with y[x] = sum_{j <= x} w[j]."""
    return np.diff(np.concatenate([[0.0], y]))


# ---- (b) the dyadic split and the random-sign readings -----------------------------------------------------------

def dyadic_parts(j, L):
    """The canonical split of {j, .., 2^L - 1} into dyadic intervals (start, length): at most one of each length."""
    K = 1 << L
    parts = []
    lo = j
    while lo < K:
        size = (lo & -lo) if lo > 0 else K
        parts.append((lo, size))
        lo += size
    return parts


def intervals_containing(x, L):
    return [((x >> l) << l, 1 << l) for l in range(L + 1)]


def sign_readings_size(K, eps):
    """The number of random-sign readings that Hoeffding's inequality and the union bound guarantee."""
    L = max(1, math.ceil(math.log2(K)))
    return math.floor(2 * L * L * (L + 1) ** 2 * math.log(2 * K * K) / eps ** 2) + 1


# ---- (e) the two amounts as a mixture of damped oscillations -----------------------------------------------------

def settle(W, h, R2, steps=None, tol=1e-13):
    """y_j = h P^j, P = I + W/R2, minus the side's share at rest; all j until settled (steps None) or j = 0..steps.
    Returns (pattern at rest, the side's share, the table d[j, x])."""
    n = W.shape[0]
    P = np.eye(n) + W / R2
    w, V = np.linalg.eig(W)
    pi = np.real(V[:, np.argmin(np.abs(w))])
    pi = pi / pi.sum()
    share = float(h @ pi)
    ys = [h.copy()]
    while (steps is None and np.max(np.abs(ys[-1] - share)) > tol and len(ys) < 200000) or (steps is not None and len(ys) <= steps):
        ys.append(ys[-1] @ P)
    return pi, share, np.array(ys) - share


def gamma_of(J, V):
    """(1/2 pi) times the integral over [-pi, pi] of min(J, pi (V + 1)/|theta|)."""
    return float(J) if J <= V + 1 else (V + 1) * (1 + math.log(J / (V + 1)))


def oscillator_state_size(K, RT2, eps, pi0):
    """The number of sampled angles that F3 (e) guarantees (R2 T = RT2), and the numbers 4r + 1 of the state."""
    V = 1 + pi0 ** -0.5
    J1 = math.ceil(math.e * RT2 + math.log(2 / eps))
    gamma = gamma_of(J1, V)
    r = math.floor(32 * gamma ** 2 * math.log(4 * K * (8 * RT2 * (gamma + 1) / eps + 2)) / eps ** 2) + 1
    return r, 4 * r + 1


# ---- (c) the two lemmas and the table close to the identity ------------------------------------------------------

def numerical_rank(A):
    s = np.linalg.svd(A, compute_uv=False)
    return int(np.sum(s > 1e-9 * s[0]))


def crossing_table(N, M, a, b, so, si, delta, cols_extra=()):
    """G[k, j] = the outside's amount at time t_k = (k delta + delta/2)/(a - b) from a unit amount at depth j delta,
    for j = 1..K, k = 1..K-1, K = floor(M / delta); the chain has toward a, away b on both sides, surface row so, si.
    Computed by uniformization with numpy (floats)."""
    v = a - b
    K = M // delta
    d = 2 * N + 1
    R = max(a + b, so + si)
    # reading h (row), h <- h P with P = I + Q/R; the chain: depth m>0 -> m-1 at rate a, -> m+1 at rate b (m<N);
    # m<0 mirrored; 0 -> 1 at so, 0 -> -1 at si.  (hP)[x] = h[x] + sum_y rate(x->y) (h[y] - h[x]) / R.
    h = np.zeros(d)
    h[N + 1:] = 1.0
    xs = np.array([N + j * delta for j in range(1, K + 1)])
    times = [(k * delta + delta / 2.0) / v for k in range(1, K)]
    means = [R * t for t in times]
    G = np.zeros((K - 1, K))
    jmax = int(max(means) + 12 * math.sqrt(max(means)) + 50)
    windows = [(int(mu - 12 * math.sqrt(mu) - 50), int(mu + 12 * math.sqrt(mu) + 50)) for mu in means]
    toward = np.full(d, a)
    away = np.full(d, b)
    for j in range(jmax + 1):
        for k, (lo, hi) in enumerate(windows):
            if lo <= j <= hi:
                G[k] += poisson.pmf(j, means[k]) * h[xs]
        new = h.copy()
        # outside depths m = 1..N  (index N+m)
        o = slice(N + 1, d)
        new[o] += (a / R) * (h[N:d - 1] - h[o])
        new[N + 1:d - 1] += (b / R) * (h[N + 2:d] - h[N + 1:d - 1])
        # inside depths m = -1..-N  (index N-|m|)
        i = slice(0, N)
        new[i] += (a / R) * (h[1:N + 1] - h[i])
        new[1:N] += (b / R) * (h[0:N - 1] - h[1:N])
        # the surface row
        new[N] += (so / R) * (h[N + 1] - h[N]) + (si / R) * (h[N - 1] - h[N])
        h = new
    return G, times


def main():
    T = Tally("check_encoding")
    rng = np.random.default_rng(20261114)

    print("F3 (a): order is kept (floats)")
    worst_o = worst_i = worst_mix = 0.0
    for trial in range(12):
        N = int(rng.integers(6, 30))
        W = random_one_step_chain(N, rng)
        Tm = float(rng.uniform(0.5, 30.0))
        Y = trajectories(W, readings(N), Tm, 200)
        worst_o = max(worst_o, float(np.max(-np.diff(Y[:, 0, :], axis=1))))
        worst_i = max(worst_i, float(np.max(np.diff(Y[:, 1, :], axis=1))))
        for i in (10, 77, 200):
            w = mixture_weights(Y[i, 0, :])
            e = rng.uniform(-1, 1, 2 * N + 1)
            cum = np.cumsum(e[::-1])[::-1]
            worst_mix = max(worst_mix, abs(float(Y[i, 0, :] @ e - w @ cum)), float(max(0.0, -w.min())), float(max(0.0, w.sum() - 1.0)))
    T.check("12 random chains that move one depth at a time: at every time the outside's amount from a unit amount never "
            "decreases with the starting depth and the inside's never increases", worst_o <= 1e-12 and worst_i <= 1e-12,
            f"largest violation {max(worst_o, worst_i):.1e}")
    T.check("for those chains the outside's amount of a random pattern is the mixture of the cumulative amounts, with weights "
            "that are not negative and add up to at most one", worst_mix <= 1e-9, f"largest discrepancy {worst_mix:.1e}")

    print("F3 (d): with paired moves order can be lost (floats)")
    N = 20
    Wc = chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0)
    Y = trajectories(Wc, readings(N), float(N), 400)
    kept = float(np.max(-np.diff(Y[:, 0, :], axis=1))) <= 1e-12 and float(np.max(np.diff(Y[:, 1, :], axis=1))) <= 1e-12
    T.check("the paired law of table C (toward 1, two depths toward 1, away 1) keeps the order", kept)
    Wb = chain(N, 0.05, 1.0, 0.05, 1.0, 1.0, 1.0, 5.0, 5.0)
    Y = trajectories(Wb, readings(N), 3.0, 300)
    drop = float(np.max(Y[:, 0, N + 1] - Y[:, 0, N + 2]))
    T.check("a paired law with a slow single move and a fast paired move toward the surface row does not: a unit amount at "
            "depth 2 leaves the outside sooner than one at depth 1", drop > 0.3, f"largest gap {drop:.2f}")
    edge = {}
    for paired_rate in (1.0, 1.05):                               # the reviewer's finding 6
        Y = trajectories(chain(N, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, paired_rate, paired_rate), readings(N), 2.0, 400)
        edge[paired_rate] = max(float(np.max(-np.diff(Y[:, 0, :], axis=1))), float(np.max(np.diff(Y[:, 1, :], axis=1))))
    T.check("the edge is where the paired rate toward the surface row equals the single rate: with both 1 the order is kept, "
            "with the paired rate 1.05 it is already lost", edge[1.0] <= 1e-12 and edge[1.05] > 1e-4,
            f"largest violation {edge[1.0]:.1e} and {edge[1.05]:.1e}")

    print("F3 (b): the dyadic split (exact) and the random-sign readings")
    ok = True
    for L in range(1, 10):
        K = 1 << L
        for j in range(K):
            parts = dyadic_parts(j, L)
            ok &= len(parts) <= (L if j > 0 else 1)
            ok &= len({size for _, size in parts}) == len(parts)
            covered = sorted(x for lo, size in parts for x in range(lo, lo + size))
            ok &= covered == list(range(j, K))
        for x in range(K):
            ok &= len(intervals_containing(x, L)) == L + 1
    for L in (3, 5):
        K = 1 << L
        for j in range(K):
            parts = set(dyadic_parts(j, L))
            for x in range(K):
                ok &= sum(1 for I in intervals_containing(x, L) if I in parts) == (1 if x >= j else 0)
    T.check("K = 2..512 (exact): {j..K-1} splits into at most log2 K dyadic intervals, one of each length; every x lies in "
            "log2 K + 1 of them; the number of intervals of the split of {j..} that contain x is 1 if x >= j and 0 if not", ok)

    L, K, r = 4, 16, 6000
    index = {}
    for l in range(L + 1):
        for start in range(0, K, 1 << l):
            index[(start, 1 << l)] = len(index)
    signs = rng.choice([-1.0, 1.0], size=(r, len(index)))
    E = np.stack([signs[:, [index[I] for I in intervals_containing(x, L)]].sum(axis=1) for x in range(K)], axis=1)      # r x K
    C = np.stack([signs[:, [index[I] for I in dyadic_parts(j, L)]].sum(axis=1) / r for j in range(K)], axis=0)          # K x r
    GT = np.array([[1.0 if x >= j else 0.0 for x in range(K)] for j in range(K)])
    eps_table = float(np.max(np.abs(C @ E - GT)))
    T.check(f"{r} random-sign readings of a position among 16 give every 'is x at least j' within 0.2 (seeded)",
            eps_table <= 0.2, f"largest error {eps_table:.3f}; Hoeffding's guarantee for 0.2 asks for {sign_readings_size(16, 0.2)} readings")
    N = 7                                                                         # 15 depths, embedded in 0..15
    worst_o = worst_i = 0.0
    for trial in range(6):
        W = random_one_step_chain(N, rng)
        Y = trajectories(W, readings(N), float(rng.uniform(1.0, 40.0)), 120)
        for i in range(0, 121, 8):
            w = mixture_weights(Y[i, 0, :])                                       # thresholds j = -N..N  <->  0..14
            rule_o = w @ C[:2 * N + 1]
            worst_o = max(worst_o, float(np.max(np.abs(rule_o @ E[:, :2 * N + 1] - Y[i, 0, :]))))
            yi = Y[i, 1, :]                                                       # not increasing in x
            wi = -np.diff(np.concatenate([yi, [0.0]]))                            # yi[x] = sum_{j >= x} wi[j]; "x <= j" = 1 - "x >= j+1"
            fore = np.zeros(2 * N + 1)
            for jj in range(2 * N + 1):
                below = 1.0 - (C[jj + 1] @ E[:, :2 * N + 1])                      # threshold jj + 1 (index 15 = beyond every depth)
                fore += wi[jj] * below
            worst_i = max(worst_i, float(np.max(np.abs(fore - yi))))
    T.check("with those readings and the exact total, both side amounts of 6 random chains on 15 depths are forecast at every "
            "sampled time within the error of the table", worst_o <= eps_table + 1e-9 and worst_i <= eps_table + 1e-9,
            f"largest errors {worst_o:.3f} (outside), {worst_i:.3f} (inside)")
    ok = True
    for K0, e0 in ((16, 0.2), (1 << 10, 0.05), (1 << 20, 0.01)):
        L0 = math.ceil(math.log2(K0))
        union = lambda r0: 2 * K0 * K0 * math.exp(-r0 * e0 ** 2 / (2 * L0 ** 2 * (L0 + 1) ** 2))
        ok &= union(sign_readings_size(K0, e0)) < 1 <= union(sign_readings_size(K0, e0) // 2)
    T.check("the count of F3 (b): at the stated number of readings the union bound over the K^2 pairs is below one, and at "
            "half that number it is not", ok)
    cross = next(L for L in range(4, 200) if sign_readings_size(1 << L, 0.05) < (1 << L))
    T.check("the guaranteed number of readings at accuracy 5 per cent falls below the number of depths only for boards with more "
            "than about 2^%d depths (so this bound says nothing at any size computed here)" % (cross - 1), cross > 30,
            f"first power of two where it does: 2^{cross}; at 2^{cross} depths it asks for {sign_readings_size(1 << cross, 0.05):.3g}")

    print("F3 (c): the two lemmas (floats)")
    ok = True
    detail = []
    for n, dim in ((40, 12), (80, 20), (200, 30), (300, 60)):
        V = rng.normal(size=(n, dim))
        V /= np.linalg.norm(V, axis=1, keepdims=True)
        S = V @ V.T
        theta = float(np.max(np.abs(S - np.eye(n))))
        bound = n / (1 + (n - 1) * theta ** 2)
        ok &= numerical_rank(S) == dim and dim >= bound - 1e-9
        detail.append(f"n={n}: rank {dim} >= {bound:.1f}")
    T.check("Lemma A on Gram tables of random unit vectors: rank >= n / (1 + (n-1) theta^2), theta the largest entry off the "
            "diagonal", ok, "; ".join(detail))
    ok = True
    detail = []
    for n, r0, k in ((60, 2, 3), (60, 3, 2), (80, 3, 3), (120, 4, 2), (150, 2, 6)):
        A = rng.normal(size=(n, r0)) @ rng.normal(size=(r0, n))
        got = numerical_rank(A ** k)
        cap = comb(r0 + k - 1, k)
        ok &= got <= cap
        detail.append(f"r={r0}, k={k}: {got} <= {cap}")
    T.check("Lemma B on random tables of rank r: the table of k-th powers of the entries has rank at most C(r+k-1, k)", ok,
            "; ".join(detail))
    ok = True
    for dim in (3, 8, 20, 60):                                   # the regular simplex: n = dim + 1 unit vectors, entries -1/dim
        n = dim + 1
        S = (1 + 1.0 / dim) * np.eye(n) - np.full((n, n), 1.0 / dim)
        bound = n / (1 + (n - 1) / dim ** 2)
        ok &= numerical_rank(S) == dim and abs(bound - dim) < 1e-9
    T.check("Lemma A is attained: for the Gram table of a regular simplex (entries -1/d off the diagonal) the bound equals the "
            "rank, d, for d = 3, 8, 20, 60", ok)
    theta = 0.161
    ok = True
    first_fail = None
    for p in range(2, 2001):
        need = lambda k: p / (1 + (p - 1) * theta ** (2 * k))
        r1 = next(r0 for r0 in range(1, p + 2) if 2 * r0 >= need(1))                         # k = 1
        kk = math.ceil(math.log(p) / (2 * math.log(1 / theta)))
        r2 = next(r0 for r0 in range(1, p + 2) if 2 * comb(r0 + kk - 1, kk) >= need(kk))    # the chosen k
        if p <= 39:
            ok &= r1 > p / 4
        elif first_fail is None and not r1 > p / 4:
            first_fail = p
        ok &= r2 >= 0.75 * math.log2(p) - 2
    T.check("the two consequences of F3 (c) for every table size p from 2 to 2000 (theta = 0.161): with k = 1 the least r "
            "allowed exceeds p/4 for p <= 39; with the chosen k it is at least (3/4) log2 p - 2", ok and first_fail == 40,
            f"r > p/4 first fails at p = {first_fail}")

    print("F3 (c): the table close to the identity, on a computed law (floats; uniformization)")
    a, b, so, si = 1.0, 0.1, 0.02, 0.02
    pi0 = 1.0 / (1.0 + (so + si) / (a - b))                                       # share of the surface row at rest (N large)
    s = 6.0
    M = 20000
    N = M + 20
    delta = math.ceil(2 * s * math.sqrt((a + b) * M / (a - b)))
    G, times = crossing_table(N, M, a, b, so, si, delta)
    K = M // delta
    n = K - 1
    eta1 = 1 / s ** 2 + (b / a) ** (N - M)
    eta2 = (1 - pi0) + 1.5 / s ** 2
    upper = min(G[k, j] for k in range(n) for j in range(k + 1, K))               # column j+1 <-> depth (j+1) delta: not crossed
    lower = max(G[k, j] for k in range(n) for j in range(0, k + 1))               # crossed
    B = G[:, 1:] - G[:, :-1]
    diag = float(np.min(np.diag(B)))
    off = float(np.max(np.abs(B - np.diag(np.diag(B)))))
    eps = 0.02
    theta = (max(eta1, eta2) + 2 * eps) / (1 - eta1 - eta2 - 2 * eps)
    T.check(f"toward 1, away 0.1, surface row 0.02 and 0.02 (share of the surface row at rest {pi0:.3f}); N = {N}, M = {M}, "
            f"spacing {delta}, {n} times and {K} depths: before a crossing the outside's amount is at least 1 - {eta1:.3f}, after "
            f"it at most {eta2:.3f}, as F2 (b) says", upper >= 1 - eta1 and lower <= eta2,
            f"computed: least before {upper:.6f}, largest after {lower:.4f}")
    T.check(f"the differences of neighbouring columns form a table with diagonal >= {1 - eta1 - eta2:.3f} and other entries <= "
            f"{max(eta1, eta2):.3f} in absolute value; with accuracy 0.02 the ratio theta is {theta:.3f} <= 1/4",
            diag >= 1 - eta1 - eta2 and off <= max(eta1, eta2) and theta <= 0.25,
            f"computed: least diagonal {diag:.4f}, largest other entry {off:.4f}; the bound (3/4) log2 n - 2 is "
            f"{0.75 * math.log2(n) - 2:.2f} at n = {n}")
    kk = math.ceil(math.log(n) / (2 * math.log(1 / theta)))
    ok = True
    for r0 in range(1, 6):
        feasible = 2 * comb(r0 + kk - 1, kk) > n / (1 + (n - 1) * theta ** (2 * kk))
        ok &= feasible == (r0 >= next(r1 for r1 in range(1, 50) if 2 * comb(r1 + kk - 1, kk) > n / (1 + (n - 1) * theta ** (2 * kk))))
    least_r = next(r1 for r1 in range(1, 50) if 2 * comb(r1 + kk - 1, kk) > n / (1 + (n - 1) * theta ** (2 * kk)))
    T.check("the arithmetic of the last step: the least r allowed by 2 C(r+k-1, k) > n / (1 + (n-1) theta^(2k)) is at least "
            "(3/4) log2 n - 2", ok and least_r >= 0.75 * math.log2(n) - 2, f"n = {n}, k = {kk}: least r = {least_r}")

    print("F3 (e): the two amounts as a mixture of damped oscillations (floats)")
    worst_id = 0.0
    bounds_ok = True
    vdetail = []
    for trial in range(4):
        Nq = int(rng.integers(4, 10))
        u = lambda lo, hi: float(rng.uniform(lo, hi))
        Wq = chain(Nq, {m: u(1.5, 3.0) for m in range(1, Nq + 1)}, {m: u(0.3, 1.2) for m in range(1, Nq + 1)},
                   {m: u(1.5, 3.0) for m in range(1, Nq + 1)}, {m: u(0.3, 1.2) for m in range(1, Nq + 1)}, u(0.3, 2.0), u(0.3, 2.0))
        R2 = 2 * float(np.max(-np.diag(Wq)))
        m = 2048
        thetas = -math.pi + 2 * math.pi * (np.arange(m) + 0.5) / m
        lam = R2 * (np.exp(1j * thetas) - 1)
        for h in readings(Nq):
            pi, share, d = settle(Wq, h, R2)
            D = np.exp(-1j * np.outer(thetas, np.arange(d.shape[0]))) @ d
            for t in (0.0, 0.2, 1.0, 3.0, 10.0, 30.0):
                rep = share + np.real((np.exp(lam * t)[:, None] * D).sum(axis=0)) / m
                worst_id = max(worst_id, float(np.max(np.abs(h @ expm(Wq * t) - rep))))
            Vx = np.sum(np.abs(np.diff(d, axis=0)), axis=0) + np.abs(d[-1])
            cap = 1 + math.sqrt(share / pi[Nq])
            bounds_ok &= bool(np.all(np.abs(D) * np.abs(np.sin(thetas / 2))[:, None] <= Vx[None, :] + 1e-9)) and float(np.max(Vx)) <= cap + 1e-9
            vdetail.append(f"{np.max(Vx):.2f} <= {cap:.2f}")
    T.check("4 random chains that move one depth at a time, both sides: at six times the amounts equal the side's share at rest "
            "plus the mixture of damped oscillations", worst_id <= 1e-9, f"largest difference {worst_id:.1e}")
    T.check("for those chains the weight satisfies |D_x(theta)| |sin(theta/2)| <= V_x, and the variation V_x is at most "
            "1 + sqrt(share of the side at rest / share of the surface row)", bounds_ok, "; ".join(vdetail))
    Ns, Th, rs = 6, 6.0, 20000
    Ws = chain(Ns, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    R2 = 2 * float(np.max(-np.diag(Ws)))
    J1 = math.ceil(math.e * R2 * Th + math.log(2 / 0.2))
    worst_state = 0.0
    times = np.linspace(0.0, Th, 241)
    truth = trajectories(Ws, readings(Ns), Th, 240)
    for k, h in enumerate(readings(Ns)):
        pi, share, d = settle(Ws, h, R2, steps=J1 - 1)
        V = 1 + math.sqrt(share / pi[Ns])
        B = lambda th: np.minimum(J1, math.pi * (V + 1) / np.maximum(np.abs(th), 1e-300))
        theta0 = math.pi * (V + 1) / J1                                           # J1 > V + 1 here, so theta0 < pi
        gamma = gamma_of(J1, V)
        # sample from the density B / (2 pi gamma): flat on |theta| < theta0, like 1/|theta| beyond
        uu = rng.uniform(size=rs)
        flat = uu < 1 / (1 + math.log(math.pi / theta0))
        mag = np.where(flat, theta0 * rng.uniform(size=rs), theta0 * np.exp(rng.uniform(size=rs) * math.log(math.pi / theta0)))
        th = mag * rng.choice([-1.0, 1.0], size=rs)
        D = np.exp(-1j * np.outer(th, np.arange(d.shape[0]))) @ d                 # r x depths
        nums = D * (gamma / B(th))[:, None]                                       # the numbers of a unit amount at each depth
        osc = np.exp(np.outer(times, R2 * (np.exp(1j * th) - 1)))                 # times x r : the state's own law
        forecast = share + np.real(osc @ nums) / rs
        worst_state = max(worst_state, float(np.max(np.abs(forecast - truth[:, k, :]))), float(np.max(np.abs(nums))) - gamma)
    size = oscillator_state_size(13, R2 * Th, 0.2, float(pi[Ns]))
    T.check(f"a state made of {rs} sampled damped oscillations for each side (seeded) forecasts both amounts on 13 depths over "
            f"36 moves within 0.1, and no number of a unit amount exceeds the bound", worst_state <= 0.1,
            f"largest error {worst_state:.3f}; the guarantee of F3 (e) for 0.2 asks for {size[0]:.3g} oscillations")
    ok = True
    for J0, V0 in ((1, 2.0), (4, 11.0), (10, 11.0), (12, 11.0), (13, 11.0), (500, 3.0), (10 ** 6, 2.5)):   # the reviewer's second look, finding 1
        th = (np.arange(400000) + 0.5) * math.pi / 400000
        numeric = float(np.sum(np.minimum(J0, math.pi * (V0 + 1) / th)) * (math.pi / 400000) / math.pi)
        ok &= abs(numeric - gamma_of(J0, V0)) <= 2e-3 * max(1.0, numeric)
    T.check("the value of Gamma: (1/2 pi) times the integral of min(J, pi (V+1)/|theta|) is J when J <= V + 1 and "
            "(V+1)(1 + ln(J/(V+1))) when J > V + 1, on seven pairs (J, V), short horizons included", ok)
    slow = []
    for name, Wslow in (("an inside that carries amounts away", chain(12, 2.0, 1.0, 1.0, 2.0, 1.0, 1.0)),
                        ("a surface row with a small share at rest", chain(8, 2.0, 1.0, 2.0, 1.0, 30.0, 30.0)),
                        ("no net transport", chain(10, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0))):
        R2s = 2 * float(np.max(-np.diag(Wslow)))
        nd = Wslow.shape[0]
        for hs in readings((nd - 1) // 2):
            pis, shares, ds = settle(Wslow, hs, R2s, tol=1e-11)
            Vx = float(np.max(np.sum(np.abs(np.diff(ds, axis=0)), axis=0) + np.abs(ds[-1])))
            cap = 1 + math.sqrt(shares / pis[(nd - 1) // 2])
            slow.append((name, Vx, cap, ds.shape[0]))
    T.check("the variation bound of step 1 on three chains that settle slowly (the reviewer's second look, finding 9): the "
            "variation is at most 1 + sqrt(share of the side at rest / share of the surface row)",
            all(v <= c + 1e-6 for _, v, c, _ in slow), "; ".join(f"{nm}: {v:.3f} <= {c:.2f} ({j} steps)" for nm, v, c, j in slow))
    grow = [oscillator_state_size(2 * N0 + 1, 12.0 * N0 * N0, 0.05, 1.0 / (2 * N0 + 1))[1] / (2 * N0 + 1) for N0 in (10 ** 3, 10 ** 6, 10 ** 9)]
    T.check("where the surface row's share at rest shrinks with the board (no net transport: 1/(2N+1), horizon N^2) the guaranteed "
            "size is larger than the board at every size, by a growing factor: F3 (e) is of use only when that share stays "
            "bounded below (finding 2)", grow[0] > 1 and grow[1] > grow[0] and grow[2] > grow[1], ", ".join(f"{g:.2g}" for g in grow))
    big = {K0: oscillator_state_size(K0, 6.0 * K0, 0.05, 0.3)[1] for K0 in (10 ** 6, 10 ** 12, 10 ** 18, 10 ** 24)}
    first = next((K0 for K0 in big if big[K0] < K0), None)
    cross2 = next(L0 for L0 in range(10, 80) if oscillator_state_size(1 << L0, 6.0 * (1 << L0), 0.05, 0.3)[1] < (1 << L0))
    T.check("the guaranteed size of that state at 5 per cent, with R2 T = 6K and the surface row holding 0.3 at rest, falls below "
            "the number of depths K only for enormous boards", first is not None and first >= 10 ** 12 and cross2 >= 30,
            "; ".join(f"K = 1e{len(str(K0)) - 1}: {v:.2g}" for K0, v in big.items()) + f"; first power of two where it does: 2^{cross2}")
    print("    planted errors")
    Wp = chain(5, 2.0, 1.0, 2.0, 1.0, 1.0, 1.0)
    R2p = 2 * float(np.max(-np.diag(Wp)))
    hp = readings(5)[0]
    pip, sharep, dp = settle(Wp, hp, R2p)
    mp = 2048
    thp = -math.pi + 2 * math.pi * (np.arange(mp) + 0.5) / mp
    Dp = np.exp(-1j * np.outer(thp, np.arange(dp.shape[0]))) @ dp
    wrong = sharep + np.real((np.exp(1j * R2p * np.sin(thp) * 1.0)[:, None] * Dp).sum(axis=0)) / mp
    T.planted("the oscillations of F3 (e) without their damping", float(np.max(np.abs(hp @ expm(Wp * 1.0) - wrong))) <= 1e-6)
    simplex = (1 + 1.0 / 20) * np.eye(21) - np.full((21, 21), 1.0 / 20)
    T.planted("Lemma A with the cube of theta in place of its square", numerical_rank(simplex) >= 21 / (1 + 20 / 20 ** 3) - 1e-9)
    T.planted("the first consequence of F3 (c) read as r > p/2", all(
        next(r0 for r0 in range(1, p + 2) if 2 * r0 >= p / (1 + (p - 1) * 0.161 ** 2)) > p / 2 for p in range(2, 40)))
    A = rng.normal(size=(80, 3)) @ rng.normal(size=(3, 80))
    T.planted("Lemma B with one variable too few: rank of the table of cubes at most C(r+k-2, k)", numerical_rank(A ** 3) <= comb(3 + 3 - 2, 3))
    G2, _ = crossing_table(N, M, a, b, so, si, delta // 12)
    B2 = G2[:, 1:] - G2[:, :-1]
    off2 = float(np.max(np.abs(B2 - np.diag(np.diag(B2)))))
    T.planted("columns twelve times closer together still give a table close to the identity", off2 <= max(eta1, eta2))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())

"""Markov chains, the gradient/circulation split, eigen-structure, finite-speed noise and the estimators that read
them from a coded record. Agent-written 2026-11-09 for MOTION-INTEGRATION.md. Standard library only (Python 3.9).

Conventions as in field_law.py: N lattice cells round the compass, cell j at angle 2*pi*j/N, loop order is
decreasing j (decreasing angle). A transition matrix P is row-stochastic: P[x][y] = Prob(next = y | now = x).
"""
import cmath
import math
import random


# ------------------------------------------------------------------ chains
def stationary(P):
    """Stationary row vector of an irreducible chain, by Gaussian elimination on pi (P - I) = 0, sum pi = 1."""
    n = len(P)
    A = [[P[j][i] - (1.0 if i == j else 0.0) for j in range(n)] for i in range(n)]   # (P^T - I)
    A[-1] = [1.0] * n
    b = [0.0] * (n - 1) + [1.0]
    for c in range(n):
        p = max(range(c, n), key=lambda r: abs(A[r][c]))
        A[c], A[p] = A[p], A[c]
        b[c], b[p] = b[p], b[c]
        piv = A[c][c]
        for r in range(c + 1, n):
            f = A[r][c] / piv
            if f:
                Ar, Ac = A[r], A[c]
                for k in range(c, n):
                    Ar[k] -= f * Ac[k]
                b[r] -= f * b[c]
    x = [0.0] * n
    for c in range(n - 1, -1, -1):
        x[c] = (b[c] - sum(A[c][k] * x[k] for k in range(c + 1, n))) / A[c][c]
    return x


def reversal(P, pi):
    """Time reversal P*[x][y] = pi[y] P[y][x] / pi[x]."""
    n = len(P)
    return [[pi[y] * P[y][x] / pi[x] for y in range(n)] for x in range(n)]


def hodge_split(P, pi):
    """P = S + A: S = (P + P*)/2 is a reversible chain (the gradient part), A = (P - P*)/2 carries all of the
    stationary current (the circulating part). Fill 1991's additive reversiblization."""
    Ps = reversal(P, pi)
    n = len(P)
    S = [[(P[x][y] + Ps[x][y]) / 2 for y in range(n)] for x in range(n)]
    A = [[(P[x][y] - Ps[x][y]) / 2 for y in range(n)] for x in range(n)]
    return S, A


def detailed_balance_violation(P, pi):
    n = len(P)
    return max(abs(pi[x] * P[x][y] - pi[y] * P[y][x]) for x in range(n) for y in range(n))


def entropy_production(P, pi):
    """Stationary entropy production per moment, sum over pairs of (J_xy) ln(pi_x P_xy / pi_y P_yx).
    Infinite if some transition has an impossible reverse."""
    n = len(P)
    ep = 0.0
    for x in range(n):
        for y in range(x + 1, n):
            a, b = pi[x] * P[x][y], pi[y] * P[y][x]
            if a == 0 and b == 0:
                continue
            if a == 0 or b == 0:
                return math.inf
            ep += (a - b) * math.log(a / b)
    return ep


def ring_chain(n, p_loop, p_back):
    """One cell per moment: to j-1 (loop order) with p_loop, to j+1 with p_back, else stay."""
    P = [[0.0] * n for _ in range(n)]
    for j in range(n):
        P[j][(j - 1) % n] += p_loop
        P[j][(j + 1) % n] += p_back
        P[j][j] += 1 - p_loop - p_back
    return P


def coherence_bound(n, affinity):
    """Barato and Seifert 2017: |Im lambda_1| / |Re lambda_1| <= cot(pi/N) tanh(affinity/2N) for continuous-time
    jump processes on N states (exact for uniform rings; conjectured in general)."""
    return (1 / math.tan(math.pi / n)) * math.tanh(affinity / (2 * n))


# ------------------------------------------------------------------ the compass read of a configuration
def lean(active, n=None):
    """The compass lean of a configuration: sum of e^{i angle} over active cells."""
    n = len(active) if n is None else n
    return sum(cmath.exp(2j * math.pi * j / n) for j, a in enumerate(active) if a)


def lean_correlation_exact(P, pi, leans, lag=1):
    """C(lag) = E[conj(lean(now)) lean(now + lag)] under the stationary chain. arg C / lag is the rotation per
    moment: negative means turning in loop order."""
    n = len(P)
    f = list(leans)
    for _ in range(lag):
        f = [sum(P[x][y] * f[y] for y in range(n) if P[x][y]) for x in range(n)]
    return sum(pi[x] * leans[x].conjugate() * f[x] for x in range(n))


def lean_correlation_series(series, lag=1):
    """Estimator from a record: series is a list of leans (complex), one per moment."""
    m = len(series) - lag
    return sum(series[t].conjugate() * series[t + lag] for t in range(m)) / m


# ------------------------------------------------------------------ estimators from a coded sequence of cells
def empirical_chain(seq, n):
    counts = [[0] * n for _ in range(n)]
    for a, b in zip(seq, seq[1:]):
        counts[a][b] += 1
    P = []
    for row in counts:
        t = sum(row)
        P.append([c / t if t else (1.0 / n) for c in row])
    return counts, P


def net_ring_current(seq, n):
    """Net count of one-cell steps in loop order (j -> j-1) minus against it (j -> j+1)."""
    fwd = back = 0
    for a, b in zip(seq, seq[1:]):
        if b == (a - 1) % n:
            fwd += 1
        elif b == (a + 1) % n:
            back += 1
    return fwd, back


def markov_order_G2(seq, n):
    """Likelihood-ratio statistic of first-order against second-order Markov (Anderson and Goodman 1957):
    G2 = 2 sum n_ijk ln( p(k | i, j) / p(k | j) ), with its degrees of freedom over observed contexts."""
    n3 = {}
    for a, b, c in zip(seq, seq[1:], seq[2:]):
        n3[(a, b, c)] = n3.get((a, b, c), 0) + 1
    return markov_order_G2_counts(n3)


def markov_order_G2_counts(n3):
    """The same statistic from triple counts {(a, b, c): n}, so that several records can be pooled without
    counting transitions across them."""
    n2 = {}
    for (a, b, c), v in n3.items():
        n2[(b, c)] = n2.get((b, c), 0) + v
    ctx2, ctx1 = {}, {}
    for (a, b, c), v in n3.items():
        ctx2[(a, b)] = ctx2.get((a, b), 0) + v
    for (b, c), v in n2.items():
        ctx1[b] = ctx1.get(b, 0) + v
    G2 = 0.0
    for (a, b, c), v in n3.items():
        G2 += 2 * v * math.log((v / ctx2[(a, b)]) / (n2[(b, c)] / ctx1[b]))
    # degrees of freedom: for each middle state b, (number of preceding a seen - 1) * (number of next c seen - 1)
    df = 0
    for b in ctx1:
        As = {a for (a, bb) in ctx2 if bb == b}
        Cs = {c for (bb, c) in n2 if bb == b}
        df += (len(As) - 1) * (len(Cs) - 1)
    return G2, df


def chi2_upper(df, z=3.09):
    """Wilson-Hilferty approximation to the chi-square quantile at standard-normal score z (3.09: 0.999)."""
    if df <= 0:
        return 0.0
    h = 2 / (9 * df)
    return df * (1 - h + z * math.sqrt(h)) ** 3


# ------------------------------------------------------------------ finite-speed motion
def persistent_walk_line(T, r_plus, r_minus, L=None):
    """Goldstein-Kac persistent walk on a line, exact distribution. Each moment the heading flips (+ to - with
    r_plus, - to + with r_minus), then the walker moves one cell along its heading. Starts at 0 with the
    heading drawn from its stationary law. Returns a list over moments of dicts {(x, h): prob}."""
    pp = r_minus / (r_plus + r_minus)
    dist = {(0, +1): pp, (0, -1): 1 - pp}
    out = [dist]
    for _ in range(T):
        new = {}
        for (x, h), p in dist.items():
            stay = 1 - (r_plus if h > 0 else r_minus)
            for h2, q in ((h, stay), (-h, 1 - stay)):
                if q:
                    k = (x + h2, h2)
                    new[k] = new.get(k, 0.0) + p * q
        dist = new
        out.append(dist)
    return out


def sample_persistent_ring(T, n, r, rng, flip_bias=0.0):
    """One sampled path round a ring of n cells. Heading -1 (loop order) or +1; flip probability r, made
    r(1 - flip_bias) from -1 and r(1 + flip_bias) from +1."""
    x, h = 0, -1
    seq = [x]
    for _ in range(T):
        rf = r * (1 - flip_bias) if h < 0 else r * (1 + flip_bias)
        if rng.random() < rf:
            h = -h
        x = (x + h) % n
        seq.append(x)
    return seq


def sample_chain(P, x0, T, rng):
    seq = [x0]
    x = x0
    for _ in range(T):
        u, acc = rng.random(), 0.0
        for y, p in enumerate(P[x]):
            acc += p
            if u < acc:
                x = y
                break
        seq.append(x)
    return seq


def continuous_ring_kernel(n, k_loop, k_back, t, terms=200):
    """exp(tL) for the continuous-time ring (rates k_loop to j-1, k_back to j+1), by uniformization:
    exp(tL) = sum_m e^{-qt} (qt)^m / m! R^m with q = k_loop + k_back and R the one-jump kernel."""
    q = k_loop + k_back
    R = ring_chain(n, k_loop / q, k_back / q)
    row = [1.0] + [0.0] * (n - 1)
    out = [0.0] * n
    w = math.exp(-q * t)
    for m in range(terms):
        for j in range(n):
            out[j] += w * row[j]
        row = [sum(row[i] * R[i][j] for i in range(n)) for j in range(n)]
        w *= q * t / (m + 1)
    return out

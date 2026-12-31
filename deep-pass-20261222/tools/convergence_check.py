"""Forcing convergence to equal weight (Dec 31, open-questions/CONVERGENCE.md). In the long run both the round process
and repeat rounds follow the share map T: the new share of a meaning m is proportional to the sum, over the positive
pairs {p, q} of the family with p + q = m, of the product of their shares. Checked:
 (1) on edges families (pairs of n marks, overlap parity) T is "square the weight matrix, then delete the diagonal":
     T(X) = offdiag(X^2)/sum, exactly, on random rational shares for n = 5 to 8;
 (2) interior fixed points: a Newton search finds only equal weight, on six families (edges on 5, 6 and 7 marks, the
     elliptic and hyperbolic sets at rank 6, the full family at rank 6); for edges families uniqueness is proved
     (CONVERGENCE.md);
 (3) on the two rank-4 families (edges on 5 marks = the elliptic set at rank 4; edges on 6 marks, modulo the all-ones
     vector = the full family at rank 4), each of four quantities moves away from equal weight in one step from a saved,
     very lopsided share vector (tools/data/convergence_witnesses.json; distances from equal weight: minus the mean log of
     M times the share, log M minus entropy, M times the sum of squares minus 1, largest/smallest), checked exactly
     (squares, ratio) or to 60 digits (logs, entropy); from the sum-of-logs, entropy and squares witnesses one step puts
     more than 99% of the weight on one meaning;
 (3b) the same quantities, and Phi, also move the wrong way in one step from moderately lopsided shares on 5 marks
     (integer shares out of a total near 1000, largest/smallest below 60), where one step leaves the largest share
     below 0.4, so nothing concentrates (the point of audits J-13 and N10);
 (4) Phi(X) = (largest eigenvalue)^2 / (sum of squared eigenvalues), at most (n - 1)/n with equality only at equal
     weight (proved), falls in one step from some shares (edges on 5 marks; checked to 60 digits).
Own code, Python 3 (numpy, scipy, mpmath)."""
import itertools, json, os
import numpy as np
from fractions import Fraction as Fr
from scipy.optimize import root, minimize
import mpmath
mpmath.mp.dps = 60
here = os.path.dirname(os.path.abspath(__file__))
rng = np.random.default_rng(20261231)
def popc(x): return bin(x).count('1')
def family(name):
    if name.startswith('edges'):
        n = int(name[5:]); S = [(1 << i) | (1 << j) for i, j in itertools.combinations(range(n), 2)]; B = lambda a, b: popc(a & b) & 1
    else:
        d = int(''.join(ch for ch in name if ch.isdigit())); Bs = lambda a, b: popc(((a & 0x5555) << 1 & b) | ((a >> 1 & 0x5555) & b)) & 1
        Qh = lambda x: sum(((x >> (2 * i)) & 1) * ((x >> (2 * i + 1)) & 1) for i in range(d // 2)) & 1
        if name.startswith('full'): S = list(range(1, 1 << d))
        elif name.startswith('hyp'): S = [x for x in range(1, 1 << d) if Qh(x)]
        else: S = [x for x in range(1, 1 << d) if (Qh(x) + (x & 1) + ((x >> 1) & 1)) & 1]
        B = Bs
    idx = {s: i for i, s in enumerate(S)}
    lines = sorted({tuple(sorted((idx[a], idx[b], idx[a ^ b]))) for a in S for b in S if a < b and B(a, b) and (a ^ b) in idx})
    return S, lines
def T_lines(x, M, lines, zero):
    y = [zero] * M
    for a, b, c in lines: y[a] += x[b] * x[c]; y[b] += x[a] * x[c]; y[c] += x[a] * x[b]
    s = sum(y); return [v / s for v in y]
ok = True
# (1) matrix form, exact
mat_ok = True
for n in (5, 6, 7, 8):
    S, lines = family('edges%d' % n); P = list(itertools.combinations(range(n), 2))
    for _ in range(5):
        x = [Fr(int(rng.integers(1, 50)), 1) for _ in P]; s = sum(x); x = [v / s for v in x]
        y1 = T_lines(x, len(P), lines, Fr(0))
        y2 = []
        for (i, j) in P:
            y2.append(sum(x[P.index(tuple(sorted((i, k))))] * x[P.index(tuple(sorted((k, j))))] for k in range(n) if k not in (i, j)))
        s2 = sum(y2); y2 = [v / s2 for v in y2]
        mat_ok &= (y1 == y2)
print('(1) edges on 5 to 8 marks: the share map equals "square the weight matrix, delete the diagonal", exactly: %s' % mat_ok)
ok &= mat_ok
# (2) interior fixed points
for name in ('edges5', 'edges6', 'edges7', 'ell6', 'hyp6', 'full6'):
    S, lines = family(name); M = len(S); L = np.array(lines)
    def T(x):
        y = np.zeros(M); a, b, c = L[:, 0], L[:, 1], L[:, 2]
        np.add.at(y, a, x[b] * x[c]); np.add.at(y, b, x[a] * x[c]); np.add.at(y, c, x[a] * x[b]); return y / y.sum()
    found = set(); conv = 0
    for trial in range(150):
        z0 = rng.normal(size=M) * [0.3, 1, 2, 4][trial % 4]
        F = lambda z: np.log(T(np.exp(z) / np.exp(z).sum())) - np.log(np.exp(z) / np.exp(z).sum())
        with np.errstate(all='ignore'):
            r = root(F, z0, method='hybr')
            if not r.success or not np.all(np.isfinite(F(r.x))) or np.max(np.abs(F(r.x))) > 1e-9: continue
        conv += 1; x = np.exp(r.x) / np.exp(r.x).sum(); found.add(round(float(x.max() / x.min()), 6))
    print('(2) %-7s %3d meanings: interior fixed points found by %d converged Newton runs (largest/smallest share): %s' % (name, M, conv, sorted(found)))
    ok &= found == {1.0} and conv > 0
# (3) exact witnesses on the rank-4 families
W = json.load(open(os.path.join(here, 'data', 'convergence_witnesses.json')))
for n in (5, 6):
    S, lines = family('edges%d' % n); M = len(S)
    # the saved vectors are indexed by pairs (i, j) in lexicographic order; map to the family's order
    P = list(itertools.combinations(range(n), 2)); order = [S.index((1 << i) | (1 << j)) for i, j in P]
    for qn in ('sum of logs', 'entropy', 'sum of squares', 'largest/smallest'):
        xp = [Fr(v) for v in W['%d %s' % (n, qn)]]; x = [Fr(0)] * M
        for k, pos in enumerate(order): x[pos] = xp[k]
        y = T_lines(x, M, lines, Fr(0))
        mp = lambda v: mpmath.mpf(v.numerator) / v.denominator
        if qn == 'sum of logs': f = lambda z: -mpmath.fsum(mpmath.log(M * mp(v)) for v in z) / M
        elif qn == 'entropy': f = lambda z: mpmath.log(M) + mpmath.fsum(mp(v) * mpmath.log(mp(v)) for v in z)
        elif qn == 'sum of squares': f = lambda z: M * sum(v * v for v in z) - 1
        else: f = lambda z: max(z) / min(z)
        v0, v1 = f(x), f(y); rises = v1 > v0
        print('(3) edges on %d marks, %-16s rises: %s (before %s, after %s; largest share after one step %.4f; largest/smallest before %.3g)' % (
            n, qn, rises, mpmath.nstr(mpmath.mpf(v0) if not isinstance(v0, Fr) else mpmath.mpf(v0.numerator) / v0.denominator, 6),
            mpmath.nstr(mpmath.mpf(v1) if not isinstance(v1, Fr) else mpmath.mpf(v1.numerator) / v1.denominator, 6), float(max(y)), float(max(x) / min(x))))
        ok &= rises
        if qn in ('sum of logs', 'entropy', 'sum of squares'): ok &= max(y) > Fr(99, 100)
# (3b) near equal weight, edges on 5 marks
S5, lines5 = family('edges5'); M5 = len(S5); L5 = np.array(lines5)
def T5(x):
    y = np.zeros(M5); a, b, c = L5[:, 0], L5[:, 1], L5[:, 2]
    np.add.at(y, a, x[b] * x[c]); np.add.at(y, b, x[a] * x[c]); np.add.at(y, c, x[a] * x[b]); return y / y.sum()
P5 = list(itertools.combinations(range(5), 2)); pos5 = {S5[k]: k for k in range(M5)}
def phi_vec(x):
    X = np.zeros((5, 5))
    for (i, j) in P5: X[i, j] = X[j, i] = x[pos5[(1 << i) | (1 << j)]]
    ev = np.linalg.eigvalsh(X); return ev[-1] ** 2 / np.sum(ev ** 2)
wrong = {'sum of logs falls': lambda x, y: np.sum(np.log(y)) < np.sum(np.log(x)) - 1e-9,
         'entropy falls': lambda x, y: -np.sum(y * np.log(y)) < -np.sum(x * np.log(x)) - 1e-9,
         'sum of squares rises': lambda x, y: np.sum(y * y) > np.sum(x * x) + 1e-12,
         'largest/smallest rises': lambda x, y: y.max() / y.min() > x.max() / x.min() + 1e-9,
         'Phi falls': lambda x, y: phi_vec(y) < phi_vec(x) - 1e-9}
for wn, test in wrong.items():
    best = None
    for sigma in (0.3, 0.5, 0.8, 1.2, 1.8):
        for _ in range(20000):
            z = rng.normal(size=M5) * sigma; x = np.exp(z - z.max()); x /= x.sum()
            w = np.maximum(1, np.round(x * 1000)).astype(int); r = w.max() / w.min()
            if best is not None and r >= best[0]: continue
            xf = w / w.sum(); yf = T5(xf)
            if test(xf, yf): best = (r, w.copy())
    r, w = best
    xe = [Fr(int(v), int(w.sum())) for v in w]; ye = T_lines(xe, M5, lines5, Fr(0))
    mp = lambda v: mpmath.mpf(v.numerator) / v.denominator
    if wn.startswith('sum of logs'): good = mpmath.fsum(mpmath.log(mp(v)) for v in ye) < mpmath.fsum(mpmath.log(mp(v)) for v in xe)
    elif wn.startswith('entropy'): good = -mpmath.fsum(mp(v) * mpmath.log(mp(v)) for v in ye) < -mpmath.fsum(mp(v) * mpmath.log(mp(v)) for v in xe)
    elif wn.startswith('sum of squares'): good = sum(v * v for v in ye) > sum(v * v for v in xe)
    elif wn.startswith('largest'): good = max(ye) / min(ye) > max(xe) / min(xe)
    else: good = phi_vec(np.array([float(v) for v in ye])) < phi_vec(np.array([float(v) for v in xe])) - 1e-12
    print('(3b) edges on 5 marks, %-22s from integer shares with largest/smallest %.2f: %s (largest share after one step %.4f)' % (wn, float(max(xe) / min(xe)), good, float(max(ye))))
    ok &= good and float(max(xe) / min(xe)) < 60 and max(ye) < Fr(4, 10)
# (4) Phi
def phi_mp(X):
    E = mpmath.eigsy(mpmath.matrix(X))[0]; ev = [E[i] for i in range(len(X))]
    return max(ev) ** 2 / mpmath.fsum(e ** 2 for e in ev)
n = 5; iu = list(itertools.combinations(range(n), 2))
def tomat(z):
    X = np.zeros((n, n)); w = np.exp(z - z.max())
    for (i, j), v in zip(iu, w): X[i, j] = X[j, i] = v
    return X / X.sum()
def Ff(X): Y = X @ X; np.fill_diagonal(Y, 0); return Y / Y.sum()
def phif(X): ev = np.linalg.eigvalsh(X); return ev[-1] ** 2 / np.sum(ev ** 2)
best = None
for trial in range(40):
    z0 = rng.normal(size=len(iu)) * [1, 2, 4, 8][trial % 4]
    g = lambda z: phif(Ff(tomat(np.clip(z, -10, 10)))) - phif(tomat(np.clip(z, -10, 10)))
    r = minimize(g, z0, method='L-BFGS-B', options={'maxiter': 300})
    if best is None or r.fun < best[0]: best = (r.fun, np.clip(r.x, -10, 10))
X = tomat(best[1]); Xq = [[mpmath.mpf(Fr(float(X[i, j])).limit_denominator(10 ** 15).numerator) / Fr(float(X[i, j])).limit_denominator(10 ** 15).denominator for j in range(n)] for i in range(n)]
Y = [[mpmath.fsum(Xq[i][k] * Xq[k][j] for k in range(n)) if i != j else mpmath.mpf(0) for j in range(n)] for i in range(n)]
p0, p1 = phi_mp(Xq), phi_mp(Y)
U = [[mpmath.mpf(0 if i == j else 1) for j in range(n)] for i in range(n)]
print('(4) Phi at equal weight on 5 marks = %s (= (n-1)/n = 0.8); a share vector where Phi falls in one step: %s -> %s' % (mpmath.nstr(phi_mp(U), 8), mpmath.nstr(p0, 8), mpmath.nstr(p1, 8)))
ok &= abs(phi_mp(U) - mpmath.mpf(4) / 5) < mpmath.mpf(10) ** -40 and p1 < p0
print(('PASS' if ok else 'FAIL') + ' edges families: the share map is "square, then delete the diagonal"; only equal weight is found as an interior fixed point on the six families searched; the four quantities and Phi each move the wrong way in one step from some shares, lopsided or near equal weight')

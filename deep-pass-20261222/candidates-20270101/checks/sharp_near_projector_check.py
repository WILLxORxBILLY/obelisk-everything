"""Check, at 50 digits, the first-order coefficient of g = G - Tr(P-P^2)/4 near a projector,
P = diag(I - eps a, eps b), W = E Theta E:  A' = 1/4 Tr(X (I+T^T T)^-1 X^T) + 1/2 Tr([(I+T^T T)^-1 - I/2] B),
X = diag(sqrt a) Theta_12, T = Theta_22;  and on the zero set (X = 0, T isometric on supp b) that
g / eps^2 -> B' >= (3/16)(|a|^2 + |b|^2)."""
import mpmath as mp, numpy as np
mp.mp.dps = 50
rng = np.random.default_rng(3)
def G(P, W):
    n = P.rows; I = mp.eye(n); U = W - P
    return -mp.mpf(1)/2 * (mp.log(mp.det(I + U * U.T)) - mp.log(mp.det(I + W)) - mp.log(mp.det(I - U)))
def skew_contraction(n, s):
    A = rng.normal(size=(n, n)); A = A - A.T; A = A / np.linalg.norm(A, 2) * s
    M = mp.matrix(A.tolist()); return (M - M.T) / 2
def msqrt_diag(v): return mp.diag([mp.sqrt(x) for x in v])
worst = 0; worst2 = mp.inf
for trial in range(30):
    r, s = rng.choice([1, 2, 3]), rng.choice([2, 4])
    n = r + s
    a = [mp.mpf(x) for x in rng.uniform(0, 1, r)]; b = [mp.mpf(x) for x in rng.uniform(0, 1, s)]
    Th = skew_contraction(n, rng.uniform(0.3, 1.0))
    X = msqrt_diag(a) * Th[0:r, r:n]; T = Th[r:n, r:n]
    K = (mp.eye(s) + T.T * T) ** -1
    Ap = (X * K * X.T)
    Ap = sum(Ap[i, i] for i in range(r)) / 4 + sum(((K - mp.eye(s) / 2) * mp.diag(b))[i, i] for i in range(s)) / 2
    def g(eps):
        p = [1 - eps * x for x in a] + [eps * x for x in b]
        P = mp.diag(p); E = msqrt_diag([1 - x for x in p]); W = E * Th * E
        return G(P, W) - sum(x - x * x for x in p) / 4
    e1, e2 = mp.mpf('1e-12'), mp.mpf('2e-12')
    est = (4 * g(e1) - g(e2)) / (2 * e1)   # Richardson: removes the eps^2 term
    worst = max(worst, abs(est - Ap) / max(abs(Ap), mp.mpf('1e-30')))
# zero set: X = 0 and T orthogonal on its block (s even), Theta_11 arbitrary
for trial in range(20):
    r, s = rng.choice([1, 2, 3]), rng.choice([2, 4])
    n = r + s
    a = [mp.mpf(x) for x in rng.uniform(0, 1, r)]; b = [mp.mpf(x) for x in rng.uniform(0, 1, s)]
    A11 = skew_contraction(r, rng.uniform(0, 1)) if r > 1 else mp.zeros(1, 1)
    Q = np.linalg.qr(rng.normal(size=(s, s)))[0]; J0 = np.kron(np.eye(s // 2), [[0, 1], [-1, 0]]); T = mp.matrix((Q @ J0 @ Q.T).tolist()); T = (T - T.T) / 2
    Th = mp.zeros(n, n); Th[0:r, 0:r] = A11; Th[r:n, r:n] = T
    def g(eps):
        p = [1 - eps * x for x in a] + [eps * x for x in b]
        P = mp.diag(p); E = msqrt_diag([1 - x for x in p]); W = E * Th * E
        return G(P, W) - sum(x - x * x for x in p) / 4
    e = mp.mpf('1e-10'); Bp = g(e) / e**2
    lower = mp.mpf(3) / 16 * (sum(x * x for x in a) + sum(x * x for x in b))
    worst2 = min(worst2, Bp / lower)
print('first-order coefficient near projectors: largest relative error', mp.nstr(worst, 3), '(30 cases, r = 1..3, s = 2 or 4)')
print('zero set: least g/eps^2 divided by (3/16)(|a|^2+|b|^2):', mp.nstr(worst2, 8), '(20 cases; must be >= 1)')

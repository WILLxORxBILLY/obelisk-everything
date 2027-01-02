"""Common tools for audit X5 (independent code; does not import the session's scripts).

Setting: party A maximally mixed (X = Gamma_AA = 0).  B block data: P = Y^T Y, W = Gamma_BB.
G(P, W) = -1/2 log[ det(I + U U^T) / (det(I + W) det(I - U)) ],  U = W - P   (Theorem 1's Schur ratio at X = 0).
Equivalent form used as a cross-check: G = 1/2 log det(I + N) - 1/2 log det(I + N N^T), N = P^1/2 (I - W)^-1 P^1/2.
Target (sharp Proposition H'): t(P) = Tr(P - P^2) / 4.
"""
import numpy as np
import mpmath as mp

# ---------------------------------------------------------------- double precision
def G(P, W):
    n = len(P); I = np.eye(n); U = W - P
    s1, a = np.linalg.slogdet(I + U @ U.T)
    s2, b = np.linalg.slogdet(I + W)
    s3, c = np.linalg.slogdet(I - U)
    assert s1 > 0 and s2 > 0 and s3 > 0
    return -0.5 * (a - b - c)

def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.T

def G_N(P, W):
    n = len(P); I = np.eye(n); Ph = msqrt(P)
    N = Ph @ np.linalg.solve(I - W, Ph)
    return 0.5 * (np.linalg.slogdet(I + N)[1] - np.linalg.slogdet(I + N @ N.T)[1])

def target(P):
    return np.trace(P - P @ P) / 4

def Gdiag(p, Th):
    """G at P = diag(p), W = E Th E, E = diag(sqrt(1-p))."""
    e = np.sqrt(np.clip(1 - p, 0, None))
    W = e[:, None] * Th * e[None, :]
    return G(np.diag(p), W)

def gradG_W(P, W):
    """Euclidean gradient of G with respect to W (matrix), G as above."""
    n = len(P); I = np.eye(n); U = W - P
    A = np.linalg.solve(I + U @ U.T, U)            # (I + U U^T)^-1 U
    B = np.linalg.inv(I + W).T                     # (I + W)^-T
    C = np.linalg.inv(I - U).T                     # (I - U)^-T
    return -0.5 * (2 * A - B + C)

def gradG_Theta_diag(p, Th):
    e = np.sqrt(np.clip(1 - p, 0, None))
    W = e[:, None] * Th * e[None, :]
    g = gradG_W(np.diag(p), W)
    g = e[:, None] * g * e[None, :]
    return (g - g.T) / 2

def proj_ball_antisym(T):
    """Nearest (Frobenius) antisymmetric contraction: antisymmetrize, clip singular values at 1."""
    T = (T - T.T) / 2
    U, s, Vt = np.linalg.svd(T)
    s = np.minimum(s, 1.0)
    R = (U * s) @ Vt
    return (R - R.T) / 2

def rand_antisym(n, rng, norm=None):
    A = rng.normal(size=(n, n)); A = A - A.T
    if norm is not None:
        A *= norm / np.linalg.norm(A, 2)
    return A

def rand_complex_structure(n, rng):
    O, _ = np.linalg.qr(rng.normal(size=(n, n)))
    J = np.kron(np.eye(n // 2), np.array([[0., 1.], [-1., 0.]]))
    return O @ J @ O.T

def rand_orth(n, rng):
    O, R = np.linalg.qr(rng.normal(size=(n, n)))
    return O * np.sign(np.diag(R))

# ---------------------------------------------------------------- high precision
def mpG(P, W):
    n = P.rows; I = mp.eye(n); U = W - P
    a = mp.det(I + U * U.T); b = mp.det(I + W); c = mp.det(I - U)
    return -mp.mpf(1) / 2 * (mp.log(a) - mp.log(b) - mp.log(c))

def mp_from_np(M):
    return mp.matrix([[mp.mpf(float(x)) for x in row] for row in np.atleast_2d(M)])

def mp_antisym_contraction(Th_np, shrink_to_one=True):
    """Build an exactly antisymmetric high-precision matrix from double entries; if its
    operator norm exceeds 1 (by rounding), rescale so that it is a contraction in high precision."""
    n = Th_np.shape[0]
    T = mp.matrix(n, n)
    for i in range(n):
        for j in range(i + 1, n):
            v = mp.mpf(float(Th_np[i, j] - Th_np[j, i])) / 2
            T[i, j] = v; T[j, i] = -v
    if shrink_to_one:
        s = mp_opnorm(T)
        if s > 1:
            T = T / s
    return T

def mp_opnorm(T):
    # operator norm = sqrt(largest eigenvalue of T^T T)
    M = T.T * T
    ev = mp.eigsy(M, eigvals_only=True)
    return mp.sqrt(max(abs(x) for x in ev))

def mpGdiag(p, T):
    """p: list of mp numbers in [0,1]; T: mp antisymmetric contraction.  P = diag(p), W = E T E."""
    n = len(p)
    e = [mp.sqrt(1 - x) for x in p]
    W = mp.matrix(n, n)
    for i in range(n):
        for j in range(n):
            W[i, j] = e[i] * T[i, j] * e[j]
    P = mp.diag(p)
    return mpG(P, W)

def mptarget_diag(p):
    return sum(x - x * x for x in p) / 4

# ---------------------------------------------------------------- exact-structure constructions in high precision
def mp_gram_schmidt(cols, maxn=None):
    """cols: list of mp column vectors (mp.matrix n x 1); returns an orthonormal list (modified Gram-Schmidt, twice),
    skipping vectors dependent on the earlier ones, and stopping after maxn vectors."""
    out = []
    for v in cols:
        if maxn is not None and len(out) >= maxn: break
        w = v.copy(); nv = mp.sqrt((v.T * v)[0, 0])
        for _ in range(2):
            for u in out:
                w = w - (u.T * w)[0, 0] * u
        nr = mp.sqrt((w.T * w)[0, 0])
        if nr <= nv * mp.mpf(10) ** (-20): continue
        out.append(w / nr)
    return out

def mp_orth(n, rng):
    A = rng.normal(size=(n, n))
    cols = mp_gram_schmidt([mp.matrix([[mp.mpf(float(A[i, j]))] for i in range(n)]) for j in range(n)])
    O = mp.matrix(n, n)
    for j in range(n):
        for i in range(n): O[i, j] = cols[j][i, 0]
    return O

def mp_complex_structure(d, rng):
    if d == 0: return mp.matrix(0, 0)
    O = mp_orth(d, rng); J = mp.matrix(d, d)
    for i in range(0, d, 2): J[i, i + 1] = 1; J[i + 1, i] = -1
    T = O * J * O.T
    return (T - T.T) / 2

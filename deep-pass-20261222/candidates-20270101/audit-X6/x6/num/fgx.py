"""fast float64 and mpmath versions of GM2 and S for a pure covariance G = Q J Q^T, Q = expm(A) (own code)"""
import numpy as np, mpmath as mp
from scipy.linalg import expm
from fg import vac, sq

def antisym_from_vec(v, n):
    A = np.zeros((n, n)); iu = np.triu_indices(n, 1); A[iu] = v; return A - A.T

def cov_from_vec(v, N, base=None):
    n = 2 * N
    Q = expm(antisym_from_vec(v, n))
    B = vac(N) if base is None else base
    return Q @ B @ Q.T

def logratio(G, nA, nB):
    """log(E_A E_B E_C / Z) = 2 GM2, from (1)"""
    a = 2 * nA; n2 = 2 * (nA + nB)
    Gab = G[:n2, :n2]; I = np.eye(n2); y = I - Gab
    O = 2 * np.linalg.inv(y) - I; OA = O[:a, :a]
    s1 = np.linalg.slogdet(y[:a, :a])[1] + np.linalg.slogdet(y[a:, a:])[1]
    s2 = np.linalg.slogdet(0.5 * (np.eye(a) + OA @ OA.T))[1] + np.linalg.slogdet(y)[1]
    return s1 - s2

def S_of(G, nA, nB):
    a, b = 2 * nA, 2 * nB
    A = slice(0, a); B = slice(a, a + b); C = slice(a + b, None)
    return sq(G[A, B] @ G[B, C]) + sq(G[B, C] @ G[C, A]) + sq(G[C, A] @ G[A, B])

# ---------- mpmath ----------
def mp_expm_antisym(A):
    return mp.expm(A)

def mp_cov(v, N, dps=60, base=None):
    with mp.workdps(dps):
        n = 2 * N
        A = mp.zeros(n, n); k = 0
        for i in range(n):
            for j in range(i + 1, n):
                A[i, j] = mp.mpf(v[k]); A[j, i] = -A[i, j]; k += 1
        Q = mp.expm(A)
        Bm = mp.matrix(vac(N) if base is None else base)
        return Q * Bm * Q.T

def mp_block(M, r0, r1, c0, c1):
    out = mp.zeros(r1 - r0, c1 - c0)
    for i in range(r0, r1):
        for j in range(c0, c1):
            out[i - r0, j - c0] = M[i, j]
    return out

def mp_sq(M):
    return mp.fsum(M[i, j] ** 2 for i in range(M.rows) for j in range(M.cols))

def mp_gm2_S(G, nA, nB, dps=60):
    with mp.workdps(dps):
        a, b = 2 * nA, 2 * nB; n2 = a + b; n = G.rows
        Gab = mp_block(G, 0, n2, 0, n2); I = mp.eye(n2); y = I - Gab
        O = 2 * mp.inverse(y) - I; OA = mp_block(O, 0, a, 0, a)
        num = mp.det(mp_block(y, 0, a, 0, a)) * mp.det(mp_block(y, a, n2, a, n2))
        den = mp.det(0.5 * (mp.eye(a) + OA * OA.T)) * mp.det(y)
        gm2 = 0.5 * mp.log(num / den)
        GAB = mp_block(G, 0, a, a, n2); GBC = mp_block(G, a, n2, n2, n); GCA = mp_block(G, n2, n, 0, a)
        S = mp_sq(GAB * GBC) + mp_sq(GBC * GCA) + mp_sq(GCA * GAB)
        orth = mp.mnorm(G * G + mp.eye(n), 1)
        return gm2, S, orth

"""X4 referee library (own code). Antisymmetric contractions, the GM2 ratio, Theorem M's one-mode map."""
import numpy as np
from scipy.linalg import expm, sqrtm, schur

J2 = np.array([[0., 1.], [-1., 0.]])


def antisym(n, rng):
    A = rng.normal(size=(n, n))
    return A - A.T


def rand_orth(n, rng):
    Q, R = np.linalg.qr(rng.normal(size=(n, n)))
    return Q * np.sign(np.diag(R))


def normal_form(mus):
    """block diagonal sum of mu_k J."""
    n = len(mus)
    D = np.zeros((2 * n, 2 * n))
    for k, m in enumerate(mus):
        D[2 * k, 2 * k + 1] = m
        D[2 * k + 1, 2 * k] = -m
    return D


def contraction_spectral(nA, nB, rng, mus=None):
    """O diag(mu_k J) O^T with O Haar on O(2(nA+nB)); mu in [0,1]."""
    n = nA + nB
    if mus is None:
        mus = rng.uniform(0, 1, size=n)
    O = rand_orth(2 * n, rng)
    return O @ normal_form(mus) @ O.T


def pure_state_cov(M, rng):
    """random pure Gaussian covariance on M modes: O J_M O^T, O Haar."""
    O = rand_orth(2 * M, rng)
    return O @ normal_form(np.ones(M)) @ O.T


def marginal_of_pure(nA, nB, nC, rng):
    G = pure_state_cov(nA + nB + nC, rng)
    a = 2 * (nA + nB)
    return G[:a, :a], G


def blocks(G, nA):
    a = 2 * nA
    return G[:a, :a], G[:a, a:], G[a:, a:]


def Kmat(G, nA):
    X, Y, W = blocks(G, nA)
    return Y.T @ np.linalg.solve(np.eye(2 * nA) - X, Y)


def ratio(G, nA):
    X, Y, W = blocks(G, nA)
    m = W.shape[0]
    U = W - Y.T @ np.linalg.solve(np.eye(2 * nA) - X, Y)
    I = np.eye(m)
    return np.linalg.det(I + U @ U.T) / (np.linalg.det(I + W) * np.linalg.det(I - U))


def opnorm(G):
    return np.linalg.norm(G, 2)


def psd_sqrt(P):
    w, V = np.linalg.eigh((P + P.T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.T


def one_mode(G, nA):
    """Theorem M's one-mode choice (n_B = 1). Returns Gamma1, tau, P, b, detP - b^2."""
    X, Y, W = blocks(G, nA)
    assert W.shape == (2, 2)
    K = Kmat(G, nA)
    P = (K + K.T) / 2
    b = (K[0, 1] - K[1, 0]) / 2
    dP = np.linalg.det(P)
    gap = dP - b * b
    if gap <= 0:
        return None, None, P, b, gap
    tau = b / np.sqrt(dP)
    X1 = tau * J2
    Y1 = np.sqrt(1 + tau * tau) * psd_sqrt(P)
    G1 = np.block([[X1, Y1], [-Y1.T, W]])
    return G1, tau, P, b, gap


def herm_schur_gap(G, nA):
    """smallest eigenvalue of I + iW - Y^T (I + iX)^{-1} Y (requires ||X|| < 1)."""
    X, Y, W = blocks(G, nA)
    m = W.shape[0]
    calG = Y.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Y)
    M = np.eye(m) + 1j * W - calG
    M = (M + M.conj().T) / 2
    return np.linalg.eigvalsh(M).min()


def min_eig_I_plus_iG(G):
    H = np.eye(G.shape[0]) + 1j * G
    return np.linalg.eigvalsh((H + H.conj().T) / 2).min()


def block_decompose_X(X):
    """real Schur form of antisymmetric X: X = O T O^T, T = sum tau_k J (2x2 blocks). Returns O, taus."""
    T, O = schur(X, output='real')
    n = X.shape[0] // 2
    taus = np.array([T[2 * k, 2 * k + 1] for k in range(n)])
    return O, taus, T


def lam(N):
    Q = N.real
    beta = N[0, 1].imag
    d = np.linalg.det(Q)
    return (d + beta ** 2) / (d - beta ** 2)


def cmap(N):
    return lam(N) * N


def one_mode_mp(G, nA, dps=60):
    """Theorem M's one-mode map in high precision; returns (||Gamma1||, gap, tau) as mpf, or (None, gap, None)."""
    import mpmath as mp
    with mp.workdps(dps):
        Gm = mp.matrix(np.asarray(G, dtype=float).tolist())
        a = 2 * nA
        X = Gm[0:a, 0:a]; Y = Gm[0:a, a:a + 2]; W = Gm[a:a + 2, a:a + 2]
        K = Y.T * mp.inverse(mp.eye(a) - X) * Y
        P = (K + K.T) / 2
        b = (K[0, 1] - K[1, 0]) / 2
        dP = mp.det(P)
        gap = dP - b * b
        if gap <= 0:
            return None, gap, None
        tau = b / mp.sqrt(dP)
        E, Q = mp.eigsy(P)
        Rh = Q * mp.diag([mp.sqrt(max(e, 0)) for e in E]) * Q.T
        Y1 = mp.sqrt(1 + tau * tau) * Rh
        G1 = mp.matrix(4, 4)
        G1[0, 1] = tau; G1[1, 0] = -tau
        for i in range(2):
            for j in range(2):
                G1[i, 2 + j] = Y1[i, j]; G1[2 + j, i] = -Y1[i, j]
                G1[2 + i, 2 + j] = W[i, j]
        E2, _ = mp.eigsy(G1.T * G1)
        # ||Gamma|| of the input, in the same precision
        E3, _ = mp.eigsy(Gm.T * Gm)
        return mp.sqrt(max(E2)), gap, tau, mp.sqrt(max(E3))

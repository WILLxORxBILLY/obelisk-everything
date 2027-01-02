"""General reduction (M_A, M_B, M_C) -> (M_B, M_B, 2 M_B), M_A >= M_B.
K = Y^T (I-X)^{-1} Y = P + B (P symmetric, B antisymmetric), Kc := P + iB.
Square block: Bt = P^{-1/2} B P^{-1/2}, X1 = Bt, Y1 = (I - Bt^2)^{1/2} P^{1/2}, W1 = W.
Claims: (1) Y1^T (I-X1)^{-1} Y1 = K; (2) G1 := Y1^T (I+iX1)^{-1} Y1 = c(conj Kc), c(N) = N + 2 B^T conj(N)^{-1} B;
(3) G := Y^T (I+iX)^{-1} Y >= G1 (Loewner), hence Gamma1 is a contraction; (4) same GM2 ratio."""
import numpy as np
rng = np.random.default_rng(99)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.conj().T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.conj().T
def rand_X(n, s):
    O, _ = np.linalg.qr(rng.normal(size=(2*n, 2*n))); D = np.zeros((2*n, 2*n))
    for k in range(n):
        t = rng.uniform(-1, 1) * s; D[2*k, 2*k+1] = t; D[2*k+1, 2*k] = -t
    return O @ D @ O.T
def ratio(X, Y, W):
    IB = np.eye(W.shape[0]); U = W - Y.T @ np.linalg.solve(np.eye(X.shape[0]) - X, Y)
    return np.linalg.det(IB + U @ U.T) / (np.linalg.det(IB + W) * np.linalg.det(IB - U))
e1 = e2 = e4 = 0.0; loew = np.inf; marg = np.inf; n = 0
for _ in range(6000):
    nB = int(rng.integers(1, 4)); nA = nB + int(rng.integers(0, 3))
    X = rand_X(nA, rng.uniform(0, 0.99)); IA = np.eye(2*nA); IB = np.eye(2*nB)
    C = rng.normal(size=(2*nA, 2*nB)); C *= rng.uniform(0.05, 1) / np.linalg.norm(C, 2)
    Y = msqrt(IA + X @ X).real @ C; Dm = msqrt(IB - C.T @ C).real
    Th = rand_X(nB, rng.uniform(0, 1)); W = Dm @ Th @ Dm - C.T @ X @ C
    K = Y.T @ np.linalg.solve(IA - X, Y); P = (K + K.T) / 2; B = (K - K.T) / 2
    if np.linalg.eigvalsh(P).min() < 1e-8 or np.linalg.eigvalsh(P + 1j*B).min() < 1e-8: continue
    Pih = np.linalg.inv(msqrt(P).real); Ph = msqrt(P).real
    Bt = Pih @ B @ Pih; X1 = Bt; Y1 = msqrt(IB - Bt @ Bt).real @ Ph
    K1 = Y1.T @ np.linalg.solve(IB - X1, Y1); e1 = max(e1, np.abs(K1 - K).max() / np.abs(K).max())
    G1 = Y1.T @ np.linalg.inv(IB + 1j*X1) @ Y1
    N = P - 1j*B; cN = N + 2 * B.T @ np.linalg.inv(N.conj()) @ B
    e2 = max(e2, np.abs(G1 - cN).max() / np.abs(cN).max())
    G = Y.T @ np.linalg.inv(IA + 1j*X) @ Y
    loew = min(loew, np.linalg.eigvalsh((G - G1 + (G - G1).conj().T) / 2).min() / np.abs(G).max())
    Gam1 = np.block([[X1, Y1], [-Y1.T, W]]); marg = min(marg, 1 - np.linalg.norm(Gam1, 2))
    e4 = max(e4, abs(ratio(X1, Y1, W) - ratio(X, Y, W)) / ratio(X, Y, W)); n += 1
print(f'cases {n} (n_B 1 to 3, n_A >= n_B): (1) K1=K {e1:.1e}; (2) G1=c(conj Kc) {e2:.1e}; '
      f'(3) min eig(G-G1)/|G| {loew:.1e}; contraction margin {marg:.1e}; (4) ratio {e4:.1e}')

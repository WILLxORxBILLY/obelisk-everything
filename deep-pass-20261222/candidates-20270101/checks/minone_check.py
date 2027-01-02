"""One-mode party (n_B = 1): check the written reduction (M_A,1,M_C) -> (1,1,2).
For a contraction Gamma_AB = [[X,Y],[-Y^T,W]] with n_B = 1, K = Y^T (I-X)^{-1} Y = P + bJ (real 2x2),
U = W - K. Single block: tau = b/sqrt(det P), Y1 = sqrt(1+tau^2) P^{1/2}, X1 = tau J, same W.
Claims checked: (1) K1 = K exactly, so U and W and the ratio agree; (2) Gamma1 is a contraction
(this is the Loewner lemma G >= lam * conj(Kc)); (3) c(N) = N + 2 (bJ)^T conj(N)^{-1} (bJ) = lam(N) N."""
import numpy as np
rng = np.random.default_rng(2027)
J = np.array([[0., 1.], [-1., 0.]])
def sqrtm_psd(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return V @ np.diag(np.sqrt(np.clip(w, 0, None))) @ V.T
def rand_antisym_contraction(n, scale):
    O, _ = np.linalg.qr(rng.normal(size=(2*n, 2*n))); D = np.zeros((2*n, 2*n))
    for k in range(n):
        t = rng.uniform(-1, 1) * scale; D[2*k, 2*k+1] = t; D[2*k+1, 2*k] = -t
    return O @ D @ O.T
def ratio(X, Y, W):
    I2 = np.eye(W.shape[0]); IA = np.eye(X.shape[0])
    U = W - Y.T @ np.linalg.solve(IA - X, Y)
    return np.linalg.det(I2 + U @ U.T) / (np.linalg.det(I2 + W) * np.linalg.det(I2 - U))
maxK = maxR = 0.0; minC = np.inf; maxRatio = 0.0; n_cases = 0
for trial in range(30000):
    nA = int(rng.integers(1, 6))
    X = rand_antisym_contraction(nA, rng.uniform(0, 0.999))
    C = rng.normal(size=(2*nA, 2)); C *= rng.uniform(0.01, 1) / max(1e-12, np.linalg.norm(C, 2))
    IA = np.eye(2*nA)
    Y = sqrtm_psd(IA + X @ X) @ C
    Dm = sqrtm_psd(np.eye(2) - C.T @ C)
    W = Dm @ (rng.uniform(-1, 1) * J) @ Dm - C.T @ X @ C
    G = np.block([[X, Y], [-Y.T, W]])
    assert np.linalg.norm(G, 2) <= 1 + 1e-9
    K = Y.T @ np.linalg.solve(IA - X, Y); P = (K + K.T) / 2; b = (K[0, 1] - K[1, 0]) / 2
    dP = np.linalg.det(P)
    if dP - b*b <= 1e-10: continue
    tau = b / np.sqrt(dP); X1 = tau * J; Y1 = np.sqrt(1 + tau*tau) * sqrtm_psd(P)
    K1 = Y1.T @ np.linalg.solve(np.eye(2) - X1, Y1)
    G1 = np.block([[X1, Y1], [-Y1.T, W]])
    maxK = max(maxK, np.abs(K1 - K).max())
    r, r1 = ratio(X, Y, W), ratio(X1, Y1, W)
    maxR = max(maxR, abs(r - r1) / r); minC = min(minC, 1 - np.linalg.norm(G1, 2))
    maxRatio = max(maxRatio, r); n_cases += 1
print(f'cases {n_cases}: max |K1-K| {maxK:.2e}; max rel |ratio1-ratio| {maxR:.2e}; '
      f'min (1 - ||Gamma1||) {minC:.2e} (>= 0 means a contraction); max ratio {maxRatio:.6f} (<= 1 means GM2 >= 0)')
# identity c(N) = lam N = N + 2 (bJ)^T conj(N)^{-1} (bJ)
worst = 0.0
for _ in range(1000):
    A = rng.normal(size=(2, 2)) + 1j*rng.normal(size=(2, 2)); N = A @ A.conj().T
    Pn = N.real; bn = N[0, 1].imag; lam = (np.linalg.det(Pn) + bn*bn) / (np.linalg.det(Pn) - bn*bn)
    worst = max(worst, np.abs(lam*N - (N + 2*(bn*J).T @ np.linalg.inv(N.conj()) @ (bn*J))).max() / np.abs(lam*N).max())
print(f'identity lam(N) N = N + 2 (bJ)^T conj(N)^-1 (bJ): max rel error {worst:.2e}')

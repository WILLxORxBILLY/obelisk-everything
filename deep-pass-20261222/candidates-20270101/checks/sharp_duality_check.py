import numpy as np
rng = np.random.default_rng(8)
def msqrt(M):
    w, V = np.linalg.eigh((M + M.T) / 2); return (V * np.sqrt(np.clip(w, 0, None))) @ V.T
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
err = 0; err_nonorth = 0
for _ in range(2000):
    n = 2 * int(rng.integers(1, 4)); O, _ = np.linalg.qr(rng.normal(size=(n, n)))
    p = rng.uniform(0, 1, n); P = O @ np.diag(p) @ O.T
    O2, _ = np.linalg.qr(rng.normal(size=(n, n))); J = np.kron(np.eye(n // 2), [[0, 1], [-1, 0]]); Th = O2 @ J @ O2.T
    a = G(P, msqrt(np.eye(n) - P) @ Th @ msqrt(np.eye(n) - P)); b = G(np.eye(n) - P, msqrt(P) @ Th @ msqrt(P))
    err = max(err, abs(a - b))
    Th2 = 0.6 * Th
    a = G(P, msqrt(np.eye(n) - P) @ Th2 @ msqrt(np.eye(n) - P)); b = G(np.eye(n) - P, msqrt(P) @ Th2 @ msqrt(P))
    err_nonorth = max(err_nonorth, abs(a - b))
print(f'orthogonal Theta: max |G(P, E Th E) - G(I-P, P^1/2 Th P^1/2)| = {err:.2e}')
print(f'control, ||Theta|| = 0.6: max difference = {err_nonorth:.2e} (the duality needs the minimal configuration)')

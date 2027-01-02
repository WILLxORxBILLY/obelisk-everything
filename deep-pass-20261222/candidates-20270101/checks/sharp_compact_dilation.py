"""(1) Check the compact form G = 1/2 log[det(I+N)/det(I+N N^T)], N = P^(1/2)(I-W)^(-1)P^(1/2), against the Schur ratio.
(2) Check K = N N^T <= S = sym N (Loewner).
(3) Dilation test: G(P (+) 0, (E (+) I) Omega (E (+) I)) versus G(P, E Theta E), Omega = [[Theta, D], [-D, -Theta]], D = sqrt(I + Theta^2)."""
import numpy as np
from scipy.linalg import sqrtm
rng = np.random.default_rng(11)
def G(P, W):
    I = np.eye(len(P)); U = W - P
    return -0.5 * (np.linalg.slogdet(I + U @ U.T)[1] - np.linalg.slogdet(I + W)[1] - np.linalg.slogdet(I - U)[1])
def Gc(P, W):
    I = np.eye(len(P)); Ph = np.real(sqrtm(P)); N = Ph @ np.linalg.inv(I - W) @ Ph
    return 0.5 * (np.linalg.slogdet(I + N)[1] - np.linalg.slogdet(I + N @ N.T)[1]), N
def rand_case(n):
    Q = np.linalg.qr(rng.normal(size=(n, n)))[0]
    p = rng.choice([rng.uniform(0, 1, n), rng.beta(0.3, 0.3, n), np.clip(rng.uniform(-0.2, 1.2, n), 0, 1)])
    P = Q @ np.diag(p) @ Q.T; P = (P + P.T) / 2
    A = rng.normal(size=(n, n)); A = A - A.T; s = np.linalg.norm(A, 2)
    Th = A / s * rng.choice([1.0, rng.uniform(0, 1), 0.999999])
    E = np.real(sqrtm(np.eye(n) - P)); E = (E + E.T) / 2
    return P, E, Th
err = 0; kmin = np.inf; up = 0; dn = 0; worst = 0
for t in range(6000):
    n = rng.choice([2, 4, 6, 8]); P, E, Th = rand_case(n); W = E @ Th @ E
    g1 = G(P, W); g2, N = Gc(P, W); err = max(err, abs(g1 - g2))
    S = (N + N.T) / 2; kmin = min(kmin, np.linalg.eigvalsh(S - N @ N.T).min())
    D = np.real(sqrtm(np.eye(n) + Th @ Th)); Om = np.block([[Th, D], [-D, -Th]])
    Et = np.block([[E, np.zeros((n, n))], [np.zeros((n, n)), np.eye(n)]]); Pt = np.block([[P, np.zeros((n, n))], [np.zeros((n, n)), np.zeros((n, n))]])
    gd = G(Pt, Et @ Om @ Et)
    if gd <= g1 + 1e-12: dn += 1
    else: up += 1
    worst = max(worst, g1 - gd)
print(f'(1) compact form vs Schur ratio: max |difference| = {err:.2e} on 6000 cases (n = 2..8)')
print(f'(2) least eigenvalue of sym N - N N^T: {kmin:.2e}')
print(f'(3) dilation: G decreased in {dn} cases, increased in {up}; largest decrease {worst:.4f}')

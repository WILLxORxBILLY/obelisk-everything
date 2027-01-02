import numpy as np
rng = np.random.default_rng(11)
J = np.array([[0., 1.], [-1., 0.]])
def lam(N):
    P = N.real; beta = N[0, 1].imag
    d = np.linalg.det(P)
    return (d + beta**2) / (d - beta**2)
def randPD():
    A = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    N = A @ A.conj().T
    return N * rng.uniform(0.01, 3)
worst = np.inf
for _ in range(200000):
    k = rng.integers(2, 5)
    Ns = [randPD() for _ in range(k)]
    S = sum(Ns)
    M = sum(lam(N) * N for N in Ns) - lam(S) * S
    M = (M + M.conj().T) / 2
    e = np.linalg.eigvalsh(M).min() / np.abs(np.linalg.eigvalsh(sum(lam(N)*N for N in Ns))).max()
    worst = min(worst, e)
print('c(N) = lam(N) N subadditive on random PD(2) families: min relative eigenvalue', worst)
# single-block identity check: every PD N is a one-block N_k, and lam equals (1+t^2)/(1-t^2), t = Im N12 / sqrt(det Re N)
N = randPD(); t = N[0, 1].imag / np.sqrt(np.linalg.det(N.real))
print('lam check', lam(N), (1 + t*t) / (1 - t*t))

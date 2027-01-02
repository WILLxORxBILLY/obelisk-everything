"""X4 t07: details of Theorem M' (working tree).
(a) The pseudo-inverse extension of c needs the range condition range(B) in range(conj N): a 2x2 example
    without it (rank-1 N with beta != 0) breaks convexity along a segment.
(b) With a rank-1 block Y_k (tau_k != 0), c(N_k) = N_k, so calG = sum c(N_k) fails as an equality
    (only calG >= sum c(N_k) holds); size of the gap.
(c) Padding A with uncorrelated pure modes: K, W, R unchanged, ||X|| = 1, and P keeps rank <= 2 M_A,
    so P > 0 never holds for M_A < M_B; the square choice is never defined on padded states.
(d) c(N) = N + 2 B^T conj(N)^-1 B (B = -Im N) equals paper 03's M_eq(N) = 2 Re(N) conj(N)^-1 Re(N) - N
    as maps on Hermitian positive definite N, sizes 2 to 8.
(e) Subadditivity of c on families of PSD rank <= 2 matrices of block form (pseudo-inverses), sizes 4, 6, 8."""
import numpy as np
from x4lib import rand_orth, normal_form, opnorm, ratio, Kmat, blocks, J2, contraction_spectral

rng = np.random.default_rng(7707)


def cmap_pinv(N):
    B = -N.imag
    return N + 2 * B.T @ np.linalg.pinv(N.conj(), rcond=1e-12, hermitian=True) @ B


def mineig(M):
    return np.linalg.eigvalsh((M + M.conj().T) / 2).min()


# (a) range condition
N0 = np.array([[1, -1j], [1j, 1]])          # = I - iJ ... check: P = I, B = J (N = P - iB)
assert np.allclose(N0, np.eye(2) - 1j * J2)
print('(a) N0 = I - iJ: eigenvalues', np.round(np.linalg.eigvalsh(N0), 12), '; B = J, range(B) = C^2, rank conj(N0) = 1')
c0 = cmap_pinv(N0)
N1 = np.eye(2, dtype=complex)
c1 = cmap_pinv(N1)
worst = np.inf
for t in [1e-1, 1e-2, 1e-3, 1e-4, 1e-6]:
    Nt = (1 - t) * N0 + t * N1
    gap = mineig((1 - t) * c0 + t * c1 - cmap_pinv(Nt))
    worst = min(worst, gap)
    print(f'    t = {t:7.0e}: min eig[(1-t) c(N0) + t c(N1) - c((1-t) N0 + t N1)] = {gap: .3e}')
print('    (negative: the pseudo-inverse value at N0 is not a convex extension; the range condition is needed)')

# (b) rank-1 block: calG - sum c(N_k)
gaps = []
for trial in range(300):
    m = int(rng.integers(1, 4)); nA = m + int(rng.integers(1, 4))
    taus = rng.uniform(-0.9, 0.9, size=nA)
    C = rng.normal(size=(2 * nA, 2 * m))
    u, sv, vt = np.linalg.svd(C[0:2, :]); C[0:2, :] = sv[0] * np.outer(u[:, 0], vt[0])   # block 0 rank 1
    C *= 0.9 / opnorm(C)
    X = normal_form(taus)
    Y = np.real(np.linalg.cholesky(np.eye(2 * nA) + X @ X.T) if False else 0) + 0
    w_, V_ = np.linalg.eigh(np.eye(2 * nA) + X @ X)
    Y = (V_ * np.sqrt(w_)) @ V_.T @ C
    calG = Y.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Y)
    sc = np.zeros((2 * m, 2 * m), dtype=complex)
    for k, t in enumerate(taus):
        Yk = Y[2 * k:2 * k + 2]
        Nk = Yk.T @ (np.eye(2) - 1j * t * J2) @ Yk / (1 + t * t)
        sc += cmap_pinv(Nk)
    D = calG - sc
    gaps.append((np.abs(D).max() / np.abs(calG).max(), mineig(D) / np.abs(calG).max(), abs(taus[0])))
g = np.array(gaps)
print(f'(b) rank-1 block 0: ||calG - sum c(N_k)|| / ||calG|| ranges {g[:,0].min():.2e} .. {g[:,0].max():.2e}; '
      f'min eig of the difference / ||calG|| >= {g[:,1].min():.1e} (so only calG >= sum c(N_k) holds)')

# (c) padding
worstK = worstR = 0.0; maxrankP = []
for trial in range(300):
    nB = int(rng.integers(2, 5)); nA = int(rng.integers(1, nB))      # M_A < M_B
    G = contraction_spectral(nA, nB, rng)
    X, Y, W = blocks(G, nA)
    r = int(rng.integers(nB - nA, nB - nA + 3))
    signs = rng.choice([-1.0, 1.0], size=r)
    Xp = np.block([[X, np.zeros((2 * nA, 2 * r))], [np.zeros((2 * r, 2 * nA)), normal_form(signs)]])
    Yp = np.vstack([Y, np.zeros((2 * r, 2 * nB))])
    Gp = np.block([[Xp, Yp], [-Yp.T, W]])
    assert opnorm(Gp) <= 1 + 1e-12
    K = Kmat(G, nA); Kp = Kmat(Gp, nA + r)
    worstK = max(worstK, np.abs(K - Kp).max())
    worstR = max(worstR, abs(ratio(G, nA) - ratio(Gp, nA + r)))
    P = (Kp + Kp.T) / 2
    sv = np.linalg.svd(P, compute_uv=False)
    maxrankP.append((int((sv > 1e-10 * sv[0]).sum()), 2 * nA, 2 * nB, opnorm(Xp)))
mr = np.array(maxrankP)
print(f'(c) padding M_A < M_B with r pure modes: |K - K_pad| <= {worstK:.1e}, |R - R_pad| <= {worstR:.1e}; '
      f'||X_pad|| = {mr[:,3].min():.15f}..{mr[:,3].max():.15f}; numerical rank of P: always <= 2 M_A '
      f'({int((mr[:,0] <= mr[:,1]).sum())} of {len(mr)}), never 2 M_B ({int((mr[:,0] == mr[:,2]).sum())} cases)')

# (d) c = paper 03's M_eq as maps
worst = 0.0
for trial in range(2000):
    n = 2 * int(rng.integers(1, 5))
    A = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
    N = A @ A.conj().T + 1e-3 * np.eye(n)
    B = -N.imag
    c = N + 2 * B.T @ np.linalg.inv(N.conj()) @ B
    Meq = 2 * N.real @ np.linalg.inv(N.conj()) @ N.real - N
    worst = max(worst, np.abs(c - Meq).max() / np.abs(c).max())
print(f'(d) c(N) = 2 Re(N) conj(N)^-1 Re(N) - N (paper 03 M_eq form) on 2000 PD N of sizes 2..8: max rel diff {worst:.1e}')

# (e) subadditivity of c on rank-2 block families (pseudo-inverse), sizes 4, 6, 8
worst = np.inf
for trial in range(20000):
    m = int(rng.integers(2, 5)); k = int(rng.integers(m, m + 4))
    Ns = []
    for _ in range(k):
        t = rng.uniform(-1, 1) * (1 - 10.0 ** rng.uniform(-6, 0))
        Yk = rng.normal(size=(2, 2 * m)) * 10.0 ** rng.uniform(-3, 1)
        Ns.append(Yk.T @ (np.eye(2) - 1j * t * J2) @ Yk / (1 + t * t))
    S = sum(Ns)
    if np.linalg.eigvalsh(S).min() < 1e-9 * np.linalg.eigvalsh(S).max():
        continue
    tot = sum(cmap_pinv(Nk) for Nk in Ns)
    D = tot - cmap_pinv(S)
    worst = min(worst, mineig(D) / np.abs(np.linalg.eigvalsh(tot)).max())
print(f'(e) c(sum N_k) <= sum c(N_k) on 20000 families of rank-2 block terms (sizes 4..8, tau up to 1 - 1e-6): '
      f'min relative eigenvalue {worst:.1e}')

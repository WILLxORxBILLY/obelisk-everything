"""X4 t11: independent check of the state-to-number bridge of the 'one-mode theorem, completed' paragraph
(d9a948c25 CROSS-FAMILY.md:204). Mapping: l1, l2 = eig(P) (SO(2) eigenbasis), b = w (W = wJ), j = -b_K (K = P + b_K J).
(1) On contractions from several families (interior, ||Gamma|| = 1, unit/repeated taus, near-singular), whenever
    P > 0 and det P > b_K^2: the six hypotheses of schur_psd_implies_4x4_contraction hold, and
    X := (1+l1^2)(1+l2^2) + 2(b+j)^2(1+l1 l2) + (b+j)^4 = det(I + U U^T),
    Y := (1+b^2)((1+l1)(1+l2) + (b+j)^2) = det(I + W) det(I - U).
(2) For arbitrary reals (l1, l2 > 0, j^2 < l1 l2, b): the hypothesis set <=> I + i b J - lam (diag(l1,l2) + i j J) >= 0,
    i.e. exactly c(conj calK) <= I + iW in the eigenbasis (no extra strength, no gap)."""
import numpy as np
from x4lib import contraction_spectral, marginal_of_pure, blocks, Kmat, opnorm, rand_orth, normal_form, J2

rng = np.random.default_rng(1111)


def lean_hyps(b, j, l1, l2):
    lam = (1 + j * j / (l1 * l2)) / (1 - j * j / (l1 * l2))
    return [l1, l2, l1 * l2 - j * j, 1 - lam * l1, 1 - lam * l2, (1 - lam * l1) * (1 - lam * l2) - (b - lam * j) ** 2], lam


def bridge(G, nA):
    X, Y, W = blocks(G, nA)
    K = Kmat(G, nA)
    P = (K + K.T) / 2; bK = (K[0, 1] - K[1, 0]) / 2; w = W[0, 1]
    l, R = np.linalg.eigh(P)
    if np.linalg.det(R) < 0:
        R[:, 0] *= -1
    l1, l2 = l
    if l1 <= 1e-9 * max(1.0, l2) or bK * bK >= l1 * l2 * (1 - 1e-9):
        return None
    b, j = w, -bK
    h, lam = lean_hyps(b, j, l1, l2)
    U = W - K; I2 = np.eye(2)
    Xs = (1 + l1 ** 2) * (1 + l2 ** 2) + 2 * (b + j) ** 2 * (1 + l1 * l2) + (b + j) ** 4
    Ys = (1 + b ** 2) * ((1 + l1) * (1 + l2) + (b + j) ** 2)
    e = max(abs(Xs - np.linalg.det(I2 + U @ U.T)) / Xs, abs(Ys - np.linalg.det(I2 + W) * np.linalg.det(I2 - U)) / Ys)
    scale = max(1.0, lam)
    return min(h[3:]) / scale, min(h[:3]), e, Ys / Xs


stats = {}
def rec(fam, G, nA):
    r = bridge(G, nA)
    s = stats.setdefault(fam, [0, 0, np.inf, 0.0, 0.0, np.inf])
    if r is None:
        s[1] += 1; return
    s[0] += 1; s[2] = min(s[2], r[0]); s[3] = max(s[3], r[2]); s[4] = max(s[4], 1 / r[3]); s[5] = min(s[5], 1 / r[3])


for trial in range(8000):
    nA = int(rng.integers(1, 9)); nC = int(rng.integers(1, nA + 2))
    G, _ = marginal_of_pure(nA, 1, nC, rng); rec('Haar marginals', G, nA)
for trial in range(8000):
    nA = int(rng.integers(1, 7)); mus = rng.uniform(0, 1, size=nA + 1); mus[:int(rng.integers(0, nA + 2))] = 1.0
    rec('spectral, some mu = 1', contraction_spectral(nA, 1, rng, mus), nA)
for trial in range(8000):
    nA = int(rng.integers(2, 7))
    G = contraction_spectral(nA, 1, rng)
    X, Y, W = blocks(G, nA)
    u, sv, vt = np.linalg.svd(Y, full_matrices=False); sv[-1] *= 10.0 ** rng.uniform(-7, -1)
    Y = (u * sv) @ vt; G = np.block([[X, Y], [-Y.T, W]])
    if opnorm(G) > 1: G /= opnorm(G)
    rec('near rank-1 Y', G, nA)

print(f"{'family':24s} {'n':>6s} {'skip':>5s} {'min scaled PSD hyp':>19s} {'max side mismatch':>18s} {'R range':>22s}")
for f, s in stats.items():
    print(f"{f:24s} {s[0]:6d} {s[1]:5d} {s[2]:19.2e} {s[3]:18.1e}   [{s[5]:.6f}, {s[4]:.6f}]")

# (2) equivalence of the hypothesis set with the 2x2 Hermitian PSD condition, for arbitrary reals
mism = 0; n = 0
for _ in range(400000):
    l1, l2 = 10.0 ** rng.uniform(-3, 0.3, size=2); j = rng.uniform(-1, 1) * np.sqrt(l1 * l2) * (1 - 10.0 ** rng.uniform(-6, 0))
    b = rng.uniform(-1.5, 1.5)
    h, lam = lean_hyps(b, j, l1, l2)
    M = np.eye(2) + 1j * b * J2 - lam * (np.diag([l1, l2]) + 1j * j * J2)
    ev = np.linalg.eigvalsh(M).min()
    hyp = min(h[3:]) >= 0
    if abs(ev) > 1e-9 * max(1.0, lam):
        n += 1; mism += (hyp != (ev >= 0))
print(f'(2) hypotheses of schur_psd_implies_4x4_contraction <=> I + ibJ - lam(diag(l1,l2) + ijJ) >= 0: '
      f'{mism} mismatches in {n} random real inputs (away from the boundary)')

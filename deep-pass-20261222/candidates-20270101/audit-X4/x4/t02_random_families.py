"""X4 t02: Theorem M's one-mode map on many families of one-mode-B contractions (own samplers).
Checks: K1 = K, R1 = R, ||Gamma1|| <= 1 (and I + i Gamma1 >= 0), and the Hermitian Schur criterion
(calG <= I + iW  <=>  ||Gamma|| <= 1 when ||X|| < 1). Families:
  F1 Haar marginals of random pure states (n_A, 1, n_C), n_A up to 12, n_C up to n_A + 1
  F2 spectral samples O diag(mu J) O^T with some mu exactly 1 (boundary of the ball)
  F3 X with repeated eigenvalues (all tau_k equal) and with eigenvalues exactly +-1 (pure A modes)
  F4 rank-deficient Y plus small perturbation (near the singular set det P = b^2)
  F5 tiny Y (weak correlation), Y of size 1e-6..1e-2
  F6 n_A = 1 with |tau_0| -> 1 (so |tau| -> 1)
"""
import sys
import numpy as np
from x4lib import (one_mode_mp, contraction_spectral, marginal_of_pure, one_mode, ratio, Kmat, opnorm, herm_schur_gap,
                   min_eig_I_plus_iG, normal_form, rand_orth, J2, blocks)

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 4401)
stats = {}


def record(fam, G, nA):
    G1, tau, P, b, gap = one_mode(G, nA)
    s = stats.setdefault(fam, dict(n=0, skipped=0, maxK=0., maxR=0., maxnorm=0., minI=np.inf, maxratio=0.,
                                   schur_mismatch=0, maxtau=0.))
    if G1 is None:
        s['skipped'] += 1
        return
    s['n'] += 1
    K = Kmat(G, nA)
    K1 = Kmat(G1, 1)
    s['maxK'] = max(s['maxK'], np.abs(K1 - K).max() / max(1e-300, np.abs(K).max()))
    r, r1 = ratio(G, nA), ratio(G1, 1)
    s['maxR'] = max(s['maxR'], abs(r - r1) / r)
    nG1 = opnorm(G1); mI = min_eig_I_plus_iG(G1)
    if nG1 > 1 + 1e-9:
        # recheck in 60-digit arithmetic from the same double-precision Gamma; excess over ||Gamma|| counts
        res = one_mode_mp(G, nA)
        s['dbl_artifacts'] = s.get('dbl_artifacts', 0) + 1
        if res[0] is None:
            s['skipped'] += 1; s['n'] -= 1
            return
        nG1 = float(res[0]) - max(0.0, float(res[3]) - 1)
        mI = 1 - nG1
        s['max_mp_excess'] = max(s.get('max_mp_excess', -1.0), float(res[0] - max(res[3], 1)))
    s['maxnorm'] = max(s['maxnorm'], nG1)
    s['minI'] = min(s['minI'], mI)
    s['maxratio'] = max(s['maxratio'], r)
    s['maxtau'] = max(s['maxtau'], abs(tau))
    # Hermitian Schur criterion on Gamma itself (needs ||X|| < 1)
    X, Y, W = blocks(G, nA)
    if opnorm(X) < 1 - 1e-9:
        crit = herm_schur_gap(G, nA) >= -1e-10
        contr = opnorm(G) <= 1 + 1e-10
        if crit != contr:
            s['schur_mismatch'] += 1


# F1: Haar marginals of pure states
for trial in range(6000):
    nA = int(rng.integers(1, 13))
    nC = int(rng.integers(1, nA + 2))
    G, _ = marginal_of_pure(nA, 1, nC, rng)
    record('F1 Haar marginals (nA<=12)', G, nA)

# F2: spectral samples with some mu exactly 1
for trial in range(6000):
    nA = int(rng.integers(1, 7))
    mus = rng.uniform(0, 1, size=nA + 1)
    k = int(rng.integers(0, nA + 2))
    mus[:k] = 1.0
    G = contraction_spectral(nA, 1, rng, mus)
    record('F2 spectral, some mu = 1', G, nA)

# F3: X with repeated / unit eigenvalues. Build Gamma = [[X, Y], [-Y^T, W]] by taking a spectral
# contraction and then conjugating ... simplest: general completion of a given X (Parrott form).
def complete(X, rng, cscale=1.0, wpar=None):
    """all contractions with prescribed antisymmetric X (||X|| <= 1), n_B = 1:
    Y = (I + X^2)^{1/2}... use D_X = (I - X X^T)^{1/2} = (I + X^2)^{1/2}; Y = D_X C;
    with antisymmetry, W = C^T X^T C + (I - C^T C)^{1/2} V (I - C^T C)^{1/2} = -C^T X C + ..."""
    n2 = X.shape[0]
    C = rng.normal(size=(n2, 2))
    C *= cscale * rng.uniform(0, 1) / max(1e-300, opnorm(C))
    w_, V_ = np.linalg.eigh(np.eye(n2) + X @ X)
    DX = (V_ * np.sqrt(np.clip(w_, 0, None))) @ V_.T
    Y = DX @ C
    w2, V2 = np.linalg.eigh(np.eye(2) - C.T @ C)
    DC = (V2 * np.sqrt(np.clip(w2, 0, None))) @ V2.T
    v = rng.uniform(-1, 1) if wpar is None else wpar
    W = -C.T @ X @ C + DC @ (v * J2) @ DC
    W = (W - W.T) / 2
    G = np.block([[X, Y], [-Y.T, W]])
    return G


for trial in range(6000):
    nA = int(rng.integers(1, 7))
    t = rng.uniform(-1, 1)
    taus = np.full(nA, t)
    if trial % 3 == 1:
        m = int(rng.integers(1, nA + 1))
        taus[:m] = rng.choice([-1.0, 1.0], size=m)   # pure A modes, tau = +-1 exactly
    if trial % 3 == 2:
        taus = rng.choice([0.0, 0.5, -0.5, 0.999999], size=nA)  # repeated values
    OA = rand_orth(2 * nA, rng)
    X = OA @ normal_form(taus) @ OA.T
    G = complete(X, rng)
    assert opnorm(G) <= 1 + 1e-9, opnorm(G)
    record('F3 repeated / unit tau', G, nA)

# F4: near rank-deficient Y: rank-1 Y plus eps E, then rescale into the ball
for trial in range(6000):
    nA = int(rng.integers(1, 7))
    G = contraction_spectral(nA, 1, rng)
    X, Y, W = blocks(G, nA)
    u, s_, vt = np.linalg.svd(Y)
    eps = 10.0 ** rng.uniform(-9, -1)
    Y2 = s_[0] * np.outer(u[:, 0], vt[0]) + eps * rng.normal(size=Y.shape) * (trial % 2) \
        + eps * s_[1] * np.outer(u[:, 1], vt[1]) * (1 - trial % 2)
    G2 = np.block([[X, Y2], [-Y2.T, W]])
    nrm = opnorm(G2)
    if nrm > 1:
        G2 = G2 / nrm
    record('F4 near rank-1 Y', G2, nA)

# F5: tiny Y
for trial in range(4000):
    nA = int(rng.integers(1, 7))
    G = contraction_spectral(nA, 1, rng)
    X, Y, W = blocks(G, nA)
    Y2 = Y * 10.0 ** rng.uniform(-6, -2) / max(1e-300, opnorm(Y))
    G2 = np.block([[X, Y2], [-Y2.T, W]])
    if opnorm(G2) > 1:
        G2 /= opnorm(G2)
    record('F5 tiny Y', G2, nA)

# F6: n_A = 1, |tau_0| -> 1 with the largest Y the contraction allows
for trial in range(4000):
    t0 = np.sign(rng.normal()) * (1 - 10.0 ** rng.uniform(-8, -1))
    X = t0 * J2
    G = complete(X, rng, cscale=1.0)
    assert opnorm(G) <= 1 + 1e-9, opnorm(G)
    record('F6 nA=1, |tau0| -> 1', G, 1)

print(f"{'family':32s} {'n':>6s} {'skip':>5s} {'max relK':>9s} {'max relR':>9s} {'max||G1||':>12s} "
      f"{'min eig(I+iG1)':>15s} {'max R':>9s} {'max|tau|':>10s} {'Schur!=':>7s}")
for fam, s in stats.items():
    print(f"{fam:32s} {s['n']:6d} {s['skipped']:5d} {s['maxK']:9.1e} {s['maxR']:9.1e} {s['maxnorm']:12.9f} "
          f"{s['minI']:15.3e} {s['maxratio']:9.6f} {s['maxtau']:10.7f} {s['schur_mismatch']:7d}")
for fam, s in stats.items():
    if s.get('dbl_artifacts'):
        print(f"  {fam}: {s['dbl_artifacts']} cases had double-precision ||Gamma1|| > 1 + 1e-9; at 60 digits the largest "
              f"||Gamma1|| - max(||Gamma||, 1) was {s['max_mp_excess']:.1e} (these rows use the 60-digit value)")

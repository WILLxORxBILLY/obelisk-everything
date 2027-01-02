"""X4 t06: Theorem M' (general form, working tree of CROSS-FAMILY.md) with own code.
For n_B = m in {1,2,3,4} and n_A >= m (up to m+6):
 (i)   K1 = K for the square choice Bt = P^-1/2 B P^-1/2, X1 = Bt, Y1 = (I - Bt^2)^1/2 P^1/2, W1 = W
 (ii)  calG1 := Y1^T (I + i X1)^-1 Y1 equals c(P - iB) = N + 2 B^T conj(N)^-1 B, and equals paper 03's
       M_eq = 2 S (S - iJ)^-1 S - (S + iJ) with S = P, J = -B (GeneralDimensionReduction.lean)
 (iii) block terms: N_k = Y_k^T (I - i t_k J) Y_k / (1 + t_k^2) (Y_k = 2 x 2m rows of Y in X's block basis);
       with pseudo-inverses c(N_k) = lam_k N_k when rank Y_k = 2; c(N_k) = N_k when rank Y_k = 1
 (iv)  calG - calG1 >= 0, Gamma1 is a contraction, R1 = R
 (v)   paper 03's compression route: Q >= S (S - iJ)^-1 S with V = (I - X^2)^-1/2 Y, Q = V^T (I + iX)^-1 V
Families: generic interior, boundary (some mu = 1), X with unit / repeated eigenvalues, near rank-deficient
Y, and blocks forced to rank 1. Apparent violations are recomputed at 50 digits."""
import sys
import numpy as np
import mpmath as mp
from x4lib import rand_orth, normal_form, opnorm, ratio, Kmat, blocks, J2, contraction_spectral

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 6606)


def hsqrt(M):
    w, V = np.linalg.eigh((M + M.conj().T) / 2)
    return (V * np.sqrt(np.clip(w, 0, None))) @ V.conj().T


def cmap_pinv(N):
    B = -N.imag
    return N + 2 * B.T @ np.linalg.pinv(N.conj(), rcond=1e-12, hermitian=True) @ B


def square_choice(G, nA):
    X, Y, W = blocks(G, nA)
    K = Kmat(G, nA)
    P = (K + K.T) / 2; B = (K - K.T) / 2
    m2 = P.shape[0]
    eP = np.linalg.eigvalsh(P); eK = np.linalg.eigvalsh(P + 1j * B)
    if eP.min() <= 1e-10 * eP.max() or eK.min() <= 1e-10 * eK.max():
        return None
    Ph = hsqrt(P).real
    Pih = np.linalg.inv(Ph)
    Bt = Pih @ B @ Pih
    Bt = (Bt - Bt.T) / 2
    Y1 = hsqrt(np.eye(m2) - Bt @ Bt).real @ Ph
    G1 = np.block([[Bt, Y1], [-Y1.T, W]])
    return G1, P, B, Bt


def complete(X, m, rng, cscale=1.0):
    """contraction with prescribed antisymmetric X (||X|| <= 1): Y = D_X C, W = -C^T X C + D_C V D_C."""
    n2 = X.shape[0]
    C = rng.normal(size=(n2, 2 * m))
    C *= cscale * rng.uniform(0.05, 1) / max(1e-300, opnorm(C))
    DX = hsqrt(np.eye(n2) + X @ X).real
    Y = DX @ C
    DC = hsqrt(np.eye(2 * m) - C.T @ C).real
    V = contraction_spectral(m, 0, rng) if m > 0 else None
    W = -C.T @ X @ C + DC @ V @ DC
    W = (W - W.T) / 2
    return np.block([[X, Y], [-Y.T, W]])


def mp_check(G, nA):
    """50-digit recomputation: min eigenvalue of I + i Gamma1 (and of I + i Gamma for reference)."""
    with mp.workdps(50):
        Gm = mp.matrix(G.tolist())
        a = 2 * nA
        m2 = Gm.rows - a
        X = Gm[0:a, 0:a]; Y = Gm[0:a, a:a + m2]; W = Gm[a:a + m2, a:a + m2]
        K = Y.T * mp.inverse(mp.eye(a) - X) * Y
        P = (K + K.T) / 2; B = (K - K.T) / 2
        E, Q = mp.eigsy(P)
        Ph = Q * mp.diag([mp.sqrt(e) for e in E]) * Q.T
        Pih = Q * mp.diag([1 / mp.sqrt(e) for e in E]) * Q.T
        Bt = Pih * B * Pih
        M2 = mp.eye(m2) - Bt * Bt
        E2, Q2 = mp.eigsy((M2 + M2.T) / 2)
        Y1 = Q2 * mp.diag([mp.sqrt(e) for e in E2]) * Q2.T * Ph
        n1 = 2 * m2
        G1 = mp.matrix(n1, n1)
        for i in range(m2):
            for j in range(m2):
                G1[i, j] = Bt[i, j]; G1[i, m2 + j] = Y1[i, j]; G1[m2 + j, i] = -Y1[i, j]
                G1[m2 + i, m2 + j] = W[i, j]
        e1 = max(mp.eigsy(G1.T * G1)[0])
        e0 = max(mp.eigsy(Gm.T * Gm)[0])
        return float(mp.sqrt(e1)), float(mp.sqrt(e0))


stats = {}


def run_case(fam, G, nA, m, OA=None, taus=None):
    s = stats.setdefault(fam, dict(n=0, skip=0, eK=0., eC=0., eMeq=0., eBlk2=0., eBlk1=0., loew=np.inf,
                                   comp=np.inf, nrm=0., eR=0., art=0, mpexcess=-1.0))
    out = square_choice(G, nA)
    if out is None:
        s['skip'] += 1
        return
    G1, P, B, Bt = out
    s['n'] += 1
    K = Kmat(G, nA); K1 = Kmat(G1, m)
    s['eK'] = max(s['eK'], np.abs(K1 - K).max() / np.abs(K).max())
    X, Y, W = blocks(G, nA)
    m2 = 2 * m
    calG1 = Y1T = None
    X1, Y1, W1 = blocks(G1, m)
    calG1 = Y1.T @ np.linalg.solve(np.eye(m2) + 1j * X1, Y1)
    N = P - 1j * B
    cN = N + 2 * B.T @ np.linalg.inv(N.conj()) @ B
    s['eC'] = max(s['eC'], np.abs(calG1 - cN).max() / np.abs(cN).max())
    S_, Jp = P, -B
    Meq = 2 * S_ @ np.linalg.inv(S_ - 1j * Jp) @ S_ - (S_ + 1j * Jp)
    s['eMeq'] = max(s['eMeq'], np.abs(Meq - cN).max() / np.abs(cN).max())
    calG = Y.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Y) if opnorm(X) < 1 - 1e-12 else None
    if calG is not None:
        D = calG - calG1
        s['loew'] = min(s['loew'], np.linalg.eigvalsh((D + D.conj().T) / 2).min() / np.abs(calG).max())
        # paper 03's compression route
        w_, V_ = np.linalg.eigh(np.eye(2 * nA) - X @ X)
        Dinv = (V_ / np.sqrt(w_)) @ V_.T
        Vm = Dinv @ Y
        Q = Vm.T @ np.linalg.solve(np.eye(2 * nA) + 1j * X, Vm)
        Sv = Vm.T @ Vm
        iJv = -(Vm.T @ (1j * X) @ Vm)
        Dq = Q - Sv @ np.linalg.inv(Sv - iJv) @ Sv
        s['comp'] = min(s['comp'], np.linalg.eigvalsh((Dq + Dq.conj().T) / 2).min() / np.abs(Q).max())
    # block claims (need the block basis of X)
    if OA is not None and calG is not None:
        Yb = OA.T @ Y
        total = np.zeros((m2, m2), dtype=complex)
        for k, t in enumerate(taus):
            Yk = Yb[2 * k:2 * k + 2, :]
            Nk = Yk.T @ (np.eye(2) - 1j * t * J2) @ Yk / (1 + t * t)
            total += (1 + t * t) / (1 - t * t) * Nk
            sv = np.linalg.svd(Yk, compute_uv=False)
            if sv[-1] > 1e-6 * max(1e-300, sv[0]):
                cNk = cmap_pinv(Nk)
                lam_k = (1 + t * t) / (1 - t * t)
                s['eBlk2'] = max(s['eBlk2'], np.abs(cNk - lam_k * Nk).max() / max(1e-300, np.abs(cNk).max()))
            elif sv[0] > 1e-8:
                cNk = cmap_pinv(Nk)
                s['eBlk1'] = max(s['eBlk1'], np.abs(cNk - Nk).max() / np.abs(Nk).max())
    nrm = opnorm(G1)
    if nrm > 1 + 1e-9:
        s['art'] += 1
        n1, n0 = mp_check(G, nA)
        s['mpexcess'] = max(s['mpexcess'], n1 - max(n0, 1.0))
        nrm = n1 - max(0.0, n0 - 1)
    s['nrm'] = max(s['nrm'], nrm)
    r, r1 = ratio(G, nA), ratio(G1, m)
    s['eR'] = max(s['eR'], abs(r - r1) / r)


for trial in range(2400):
    m = int(rng.integers(1, 5))
    nA = m + int(rng.integers(0, 7))
    fam_id = trial % 5
    if fam_id == 0:      # generic, prescribed block form of X
        taus = rng.uniform(-1, 1, size=nA) * rng.uniform(0, 0.999)
        OA = rand_orth(2 * nA, rng)
        G = complete(OA @ normal_form(taus) @ OA.T, m, rng)
        run_case('generic (Parrott)', G, nA, m, OA, taus)
    elif fam_id == 1:    # spectral with some mu = 1 exactly
        mus = rng.uniform(0, 1, size=nA + m); k = int(rng.integers(0, nA + m + 1)); mus[:k] = 1.0
        G = contraction_spectral(nA, m, rng, mus)
        run_case('spectral, some mu = 1', G, nA, m)
    elif fam_id == 2:    # repeated taus, some exactly +-1
        t = rng.uniform(-0.99, 0.99)
        taus = np.full(nA, t)
        if trial % 2:
            r_ = int(rng.integers(1, max(2, nA - m + 1)))
            taus[:r_] = rng.choice([-1.0, 1.0], size=r_)
        OA = rand_orth(2 * nA, rng)
        G = complete(OA @ normal_form(taus) @ OA.T, m, rng)
        run_case('repeated / unit taus', G, nA, m, OA if np.all(np.abs(taus) < 1) else None, taus)
    elif fam_id == 3:    # blocks forced to rank 1 (Y_k rank 1 for every other block)
        taus = rng.uniform(-0.95, 0.95, size=nA)
        OA = rand_orth(2 * nA, rng)
        G = complete(normal_form(taus), m, rng)
        X, Y, W = blocks(G, nA)
        for k in range(0, nA, 2):
            u, sv, vt = np.linalg.svd(Y[2 * k:2 * k + 2, :])
            Y[2 * k:2 * k + 2, :] = sv[0] * np.outer(u[:, 0], vt[0])
        G = np.block([[X, Y], [-Y.T, W]])
        if opnorm(G) > 1:
            G = G / opnorm(G)
            taus = taus / opnorm(np.block([[X, Y], [-Y.T, W]]))
        G = np.block([[OA, np.zeros((2 * nA, 2 * m))], [np.zeros((2 * m, 2 * nA)), np.eye(2 * m)]]) @ G @ \
            np.block([[OA, np.zeros((2 * nA, 2 * m))], [np.zeros((2 * m, 2 * nA)), np.eye(2 * m)]]).T
        run_case('half the blocks rank 1', G, nA, m, OA, taus)
    else:                # near column-rank-deficient Y
        G = contraction_spectral(nA, m, rng)
        X, Y, W = blocks(G, nA)
        u, sv, vt = np.linalg.svd(Y, full_matrices=False)
        sv[-1] *= 10.0 ** rng.uniform(-8, -2)
        Y = (u * sv) @ vt
        G = np.block([[X, Y], [-Y.T, W]])
        if opnorm(G) > 1:
            G /= opnorm(G)
        run_case('near rank-deficient Y', G, nA, m)

hdr = (f"{'family':24s} {'n':>5s} {'skip':>4s} {'K1=K':>8s} {'G1=c':>8s} {'c=Meq':>8s} {'blk rk2':>8s} {'blk rk1':>8s} "
       f"{'min eig(G-G1)':>13s} {'compress':>9s} {'max||G1||':>12s} {'R1=R':>8s}")
print(hdr)
for fam, s in stats.items():
    print(f"{fam:24s} {s['n']:5d} {s['skip']:4d} {s['eK']:8.1e} {s['eC']:8.1e} {s['eMeq']:8.1e} {s['eBlk2']:8.1e} "
          f"{s['eBlk1']:8.1e} {s['loew']:13.1e} {s['comp']:9.1e} {s['nrm']:12.9f} {s['eR']:8.1e}")
for fam, s in stats.items():
    if s['art']:
        print(f"  {fam}: {s['art']} double-precision cases with ||Gamma1|| > 1 + 1e-9; at 50 digits the largest "
              f"||Gamma1|| - max(||Gamma||, 1) is {s['mpexcess']:.1e}")

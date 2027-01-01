"""Primary-literature formulas recomputed with own code.
 (a) Berthiere-Parez arXiv:2307.11009 Eqs. (21)-(22) at m=n=2 (number-conserving free fermions):
     Z_BP = (Tr rho_AB^2)^2 * det[(C_A^(2))^2 + (1-C_A^(2))^2]  vs direct contraction (contiguous A,B,C).
 (b) Harper-Mollabashi-Takayanagi-Tasuki arXiv:2506.10396 Eqs. (93)-(100): exact two-site critical
     transverse-field Ising values; our own contraction of their listed correlators vs their closed form.
     For adjacent sites (r=1) the spin and fermion reduced states coincide, so this is a fermionic-Gaussian
     GM2 value on a (1,1,M_C -> infinity) partition, published June 2025.
 (c) Exact diagonalisation of a critical open Ising chain (L=14): adjacent middle sites; Gaussianity of the
     Jordan-Wigner image checked via its Majorana covariance.
 (d) Majorana canonical-purification route (reflected-entropy method for paired Gaussian states) vs direct.
Run: python3 check_literature_formulas.py | tee check_literature_formulas.log"""
import sys, os, json, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from scipy.linalg import sqrtm
import scipy.sparse as sps
import scipy.sparse.linalg as spla
from fm_core import majoranas, rhoAB_np, z2_np, purities_np, gm2_np

GMAX = 0.5 * math.log(125 / 81)
rng = np.random.default_rng(11)
out = {}

# ---------------------------------------------------------------- (a) Berthiere-Parez at m=n=2
def annihilators(M, gam):
    return [(gam[2 * j] + 1j * gam[2 * j + 1]) / 2 for j in range(M)]
def slater_state(M, Np, gam):
    X = rng.normal(size=(M, Np)) + 1j * rng.normal(size=(M, Np))
    U, _ = np.linalg.qr(X)
    cs = annihilators(M, gam)
    psi = np.zeros(2 ** M, dtype=complex); psi[0] = 1.0
    for k in range(Np):
        bdag = sum(U[j, k] * cs[j].conj().T for j in range(M))
        psi = bdag @ psi
    return psi / np.linalg.norm(psi)
def corr(psi, M, gam):
    cs = annihilators(M, gam)
    return np.array([[np.vdot(psi, cs[i].conj().T @ cs[j] @ psi) for j in range(M)] for i in range(M)])
def bp_Z(C, MA, MB):
    n = MA + MB
    Cab = C[:n, :n]
    w, V = np.linalg.eigh((Cab + Cab.conj().T) / 2)
    w = np.clip(w.real, 0, 1)
    den = w ** 2 + (1 - w) ** 2
    f11 = V @ np.diag(w ** 2 / den) @ V.conj().T
    f12 = V @ np.diag(w * (1 - w) / den) @ V.conj().T
    f22 = V @ np.diag((1 - w) ** 2 / den) @ V.conj().T
    C2 = np.block([[f11, f12], [f12, f22]])
    idx = list(range(MA)) + [n + i for i in range(MA)]
    CA = C2[np.ix_(idx, idx)]
    mu = np.linalg.eigvalsh((CA + CA.conj().T) / 2)
    PR = float(np.prod(mu ** 2 + (1 - mu) ** 2))
    EC = float(np.prod(den))
    return EC ** 2 * PR
print("== (a) Berthiere-Parez Eqs.(21)-(22), m=n=2, vs direct contraction ==")
resa = {}
for (MA, MB, MC) in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (2, 1, 2), (1, 2, 2), (3, 1, 1)]:
    M = MA + MB + MC; gam = majoranas(M)
    worst = 0.0
    for trial in range(15):
        Np = rng.integers(1, M)
        psi = slater_state(M, Np, gam)
        C = corr(psi, M, gam)
        rho = rhoAB_np(psi, MA, MB, MC)
        Z = z2_np(rho, 2 ** MA, 2 ** MB)
        worst = max(worst, abs(bp_Z(C, MA, MB) - Z) / Z)
    resa[str((MA, MB, MC))] = worst
    print(f"  {(MA,MB,MC)}: max relative difference BP vs direct = {worst:.2e}")
# W state through BP, exactly as in the dossier text
gam3 = majoranas(3)
W = np.zeros(8, dtype=complex); W[[4, 2, 1]] = 1 / np.sqrt(3)
C = corr(W, 3, gam3)
print(f"  W: C_AB = {np.round(C[:2,:2].real,6).tolist()}, Z_BP = {bp_Z(C,1,1):.12f} (1/9 = {1/9:.12f})")
out['BP'] = resa

# ---------------------------------------------------------------- (b) Harper et al. two-site Ising
def H_(r):
    return math.prod(k ** (r - k) for k in range(1, r))
def harper_closed(r):
    zz = (4 ** r / (2 * math.pi)) ** r * H_(r) ** 4 / H_(2 * r)
    S23 = -0.5 * math.log((0.5 * zz) ** 4 * (1 + 1 / (4 * r * r - 1) ** 4) + 2 ** 12 / math.pi ** 8 * r ** 8 / (4 * r * r - 1) ** 4
                          + 1 / math.pi ** 2 * sum((16 * r * r / (math.pi ** 2 * (4 * r * r - 1))) ** n for n in (0, 1, 2))
                          + (math.pi ** 4 + 32) / (16 * math.pi ** 4))
    S2AB = -math.log((0.5 * zz) ** 2 * (1 + 1 / (4 * r * r - 1) ** 2) + 64 / math.pi ** 4 * r ** 4 / (4 * r * r - 1) ** 2
                     + (math.pi ** 2 + 8) / (4 * math.pi ** 2))
    S2A = math.log(2 * math.pi ** 2 / (math.pi ** 2 + 4))
    return S23, S2AB, S2A, S23 - 0.5 * (2 * S2A + S2AB)
Pm = [np.eye(2), np.array([[0, 1], [1, 0]]), np.array([[0, -1j], [1j, 0]]), np.diag([1, -1])]
def our_from_correlators(r):
    x = 2 / math.pi
    xx = 4 / math.pi ** 2 / (4 * r * r - 1) + x ** 2
    zz = (4 ** r / (2 * math.pi)) ** r * H_(r) ** 4 / H_(2 * r)
    yy = -zz / (4 * r * r - 1)
    T = np.zeros((4, 4)); T[0, 0] = 1; T[1, 0] = T[0, 1] = x; T[1, 1] = xx; T[2, 2] = yy; T[3, 3] = zz
    rho = sum(T[i, j] * np.kron(Pm[i], Pm[j]) for i in range(4) for j in range(4)) / 4
    Zp = np.trace((T.T @ T) @ (T.T @ T)) / 16           # Pauli route
    Zr = z2_np(rho, 2, 2)                                  # realignment route
    EA, EB, EC = purities_np(rho, 2, 2)
    ev = np.linalg.eigvalsh(rho)
    return Zp, Zr, (EA, EB, EC), ev
print("== (b) Harper et al. 2025, critical TFIM, single sites at distance r ==")
resb = {}
for r in (1, 2, 3, 5):
    S23, S2AB, S2A, kap = harper_closed(r)
    Zp, Zr, (EA, EB, EC), ev = our_from_correlators(r)
    ours = -0.5 * math.log(Zp / (EA * EB * EC))
    resb[r] = dict(harper_kappa=kap, our_GM2=ours, Z_pauli_minus_realign=float(abs(Zp - Zr)), min_eig=float(ev.min()))
    print(f"  r={r}: Harper closed-form kappa_2 = {kap:.10f} | our contraction of their correlators = {ours:.10f} | "
          f"S2(A) check {S2A:.6f} vs {-math.log(EA):.6f} | rho_AB min eig {ev.min():.3e}")
out['Harper'] = resb
print(f"  r=1 (adjacent, spin = fermion): GM2 = {resb[1]['our_GM2']:.10f}, inside [0, {GMAX:.6f}]: {0 <= resb[1]['our_GM2'] <= GMAX}")

# ---------------------------------------------------------------- (c) ED of critical open TFIM chain
def tfim_ground(L, h=1.0):
    X = sps.csr_matrix([[0, 1], [1, 0]]); Zs = sps.csr_matrix([[1, 0], [0, -1]]); I = sps.identity(2, format='csr')
    def op(o, i):
        m = sps.identity(1, format='csr')
        for k in range(L):
            m = sps.kron(m, o if k == i else I, format='csr')
        return m
    H = sps.csr_matrix((2 ** L, 2 ** L))
    for i in range(L - 1):
        H = H - op(Zs, i) @ op(Zs, i + 1)      # ferromagnetic coupling along z
    for i in range(L):
        H = H - h * op(X, i)                    # transverse field along x
    w, v = spla.eigsh(H, k=2, which='SA')
    return v[:, np.argmin(w)], np.sort(w)
L = 14
psi, w = tfim_ground(L)
print(f"== (c) ED, critical open TFIM, L={L}: gap {w[1]-w[0]:.4f} ==")
# the transverse direction x is the local parity; rotate so that it becomes Z (Hadamard on every site), then JW
Hd = np.array([[1, 1], [1, -1]]) / np.sqrt(2)
psiH = psi.reshape([2] * L)
for k in range(L):
    psiH = np.tensordot(Hd, psiH, axes=([1], [k]))
    psiH = np.moveaxis(psiH, 0, k)
psiH = psiH.reshape(-1)
par = np.array([(-1) ** bin(i).count('1') for i in range(2 ** L)])
print(f"  global parity <prod Z> = {np.vdot(psiH, par * psiH).real:+.6f} (parity-definite)")
resc = {}
for j in (L // 2 - 1, 2):
    order = [j, j + 1] + [k for k in range(L) if k not in (j, j + 1)]
    T = psiH.reshape([2] * L).transpose(order).reshape(-1)
    g2, Z, E = gm2_np(T, 1, 1, L - 2)
    resc[j] = g2
    print(f"  adjacent sites ({j},{j+1}): GM2 = {g2:.8f}")
# Gaussianity of the JW image (Majorana covariance of the rotated state), dense ops on 2^14: use sparse Pauli strings
def maj_sparse(L):
    X = sps.csr_matrix([[0, 1], [1, 0]], dtype=complex); Y = sps.csr_matrix([[0, -1j], [1j, 0]]); Zs = sps.csr_matrix([[1, 0], [0, -1]], dtype=complex); I = sps.identity(2, format='csr', dtype=complex)
    g = []
    for j in range(L):
        for P in (X, Y):
            m = sps.identity(1, format='csr', dtype=complex)
            for k in range(L):
                m = sps.kron(m, Zs if k < j else (P if k == j else I), format='csr')
            g.append(m)
    return g
gs = maj_sparse(L)
vecs = [gg @ psiH for gg in gs]
G = np.zeros((2 * L, 2 * L))
for a_ in range(2 * L):
    for b_ in range(2 * L):
        if a_ != b_:
            G[a_, b_] = np.real(-1j * np.vdot(psiH, gs[a_] @ vecs[b_]))
sv = np.linalg.svd(G, compute_uv=False)
print(f"  JW image: Majorana covariance singular values in [{sv.min():.10f}, {sv.max():.10f}] -> pure fermionic Gaussian")
out['ED'] = dict(L=L, GM2_adjacent_middle=resc[L // 2 - 1], cov_sv_min=float(sv.min()), cov_sv_max=float(sv.max()))

# ---------------------------------------------------------------- (d) Majorana canonical purification (paired states)
# rho^(2) = rho^2/Tr rho^2 has covariance G2 = 2 G (I - G^2)^{-1}; its purification (the normalised vectorisation of
# rho_AB) has covariance [[G2, R],[ -R, -G2 ]] with R = sqrt(I + G2^2); restrict to A (original) + A (copy):
# purity P_R = prod over normal modes (1 + mu^2)/2 = 2^{-2 M_A} det(I + Gam_{AA*}) ; then Z = (Tr rho_AB^2)^2 P_R.
# This is the reflected-entropy route used for general fermionic Gaussian states (Bueno-Casini 2020 for m=1;
# Liu et al. arXiv:2410.08284 App. C for multi-entropy).  Compared with the direct contraction:
from fm_core import random_gaussian, gaussian_state_from_cov, purity_from_cov
from scipy.linalg import sqrtm
def z_purification(G, MA, MB):
    n = 2 * (MA + MB)
    g = G[:n, :n]
    I = np.eye(n)
    G2 = 2 * g @ np.linalg.inv(I - g @ g)
    R = np.real(sqrtm(I + G2 @ G2))
    P = np.block([[G2, R], [-R, -G2]])
    idx = list(range(2 * MA)) + [n + i for i in range(2 * MA)]
    PR = 2.0 ** (-2 * MA) * np.linalg.det(np.eye(len(idx)) + P[np.ix_(idx, idx)])
    EC = 2.0 ** (-(MA + MB)) * np.linalg.det(I + g)
    return EC ** 2 * PR
print("== (d) Majorana canonical-purification formula (general paired states) vs direct contraction ==")
resd = {}
for (MA, MB, MC) in [(1, 1, 1), (2, 1, 1), (1, 2, 1), (1, 1, 2), (2, 2, 1), (2, 1, 2), (3, 1, 1)]:
    M = MA + MB + MC; gam = majoranas(M); worst = 0.0
    for sector in (+1, -1):
        for trial in range(10):
            G = random_gaussian(MA, MB, MC, rng, sector)
            psi = gaussian_state_from_cov(G, gam)
            Z = z2_np(rhoAB_np(psi, MA, MB, MC), 2 ** MA, 2 ** MB)
            worst = max(worst, abs(z_purification(G, MA, MB) - Z) / Z)
    resd[str((MA, MB, MC))] = worst
    print(f"  {(MA,MB,MC)}: max relative difference purification-route vs direct = {worst:.2e}")
out['purification_route'] = resd
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_literature_formulas.json'), 'w'), indent=1, default=float)
print("DONE")

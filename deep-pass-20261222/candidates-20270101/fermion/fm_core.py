"""Core routines for the fermionic multi-entropy dossier (own code; nothing from the collection).

Conventions (fixed here, used everywhere):
  * Fock/JW basis: qubit j carries occupation n_j in {0,1}; basis index = sum n_j 2^(M-1-j)
    (mode 0 is the most significant bit).  |n> = (c_0^dag)^{n_0} ... (c_{M-1}^dag)^{n_{M-1}} |vac>.
  * Parties are contiguous blocks in this order: A = modes [0, MA), B = [MA, MA+MB), C = rest.
  * Replica wiring (n=2, q=3): g_A = (12)(34), g_B = (13)(24), g_C = e, i.e.
        Z = sum rho(a1 b1; a2 b3) rho(a2 b2; a1 b4) rho(a3 b3; a4 b1) rho(a4 b4; a3 b2),
    rho = rho_AB = Tr_C |psi><psi|, first slot = ket (row), second = bra (column).
  * GM_2 = -(1/2) log( Z / (E_A E_B E_C) ),  E_X = Tr rho_X^2.
  * Majoranas (JW): gamma_{2j} = Z^{(x)j} X_j,  gamma_{2j+1} = Z^{(x)j} Y_j   (0-based).
  * Covariance in the MANUSCRIPT sign convention: Gam[mu,nu] = -(i/2) <[gamma_mu, gamma_nu]>,
    so the vacuum has Gam[2j,2j+1] = +1 = <(-1)^{n_j}> and Pf(Gam_vac) = +1.
Exact routines accept Python Fractions (or sympy objects); numeric ones use numpy.
"""
from fractions import Fraction
from itertools import product, permutations
import numpy as np


# ---------------------------------------------------------------- exact helpers
def rho_AB_from_psi(psi, MA, MB, MC):
    """Exact rho_AB[(a,b),(a',b')] = sum_c psi[a,b,c] conj(psi[a',b',c]) for a dict/list psi
    indexed by basis integer; works for Fraction and sympy entries (conj via .conjugate if present)."""
    dA, dB, dC = 2 ** MA, 2 ** MB, 2 ** MC
    def amp(a, b, c):
        return psi[(a * dB + b) * dC + c]
    def cj(z):
        return z.conjugate() if hasattr(z, 'conjugate') and not isinstance(z, Fraction) else z
    rho = {}
    for a in range(dA):
        for b in range(dB):
            for a2 in range(dA):
                for b2 in range(dB):
                    s = 0
                    for c in range(dC):
                        s += amp(a, b, c) * cj(amp(a2, b2, c))
                    rho[(a, b, a2, b2)] = s
    return rho, dA, dB


def z2_direct(rho, dA, dB):
    """Definition: explicit four-replica index sum (g_A=(12)(34), g_B=(13)(24), g_C=e)."""
    Z = 0
    # split as sum_{b1..b4} P(b1,b2,b3,b4) * P'(b3,b4,b1,b2) to save time (pure algebra, no identity used)
    for b1, b2, b3, b4 in product(range(dB), repeat=4):
        s12 = 0
        for a1, a2 in product(range(dA), repeat=2):
            s12 += rho[(a1, b1, a2, b3)] * rho[(a2, b2, a1, b4)]
        if s12 == 0:
            continue
        s34 = 0
        for a3, a4 in product(range(dA), repeat=2):
            s34 += rho[(a3, b3, a4, b1)] * rho[(a4, b4, a3, b2)]
        Z += s12 * s34
    return Z


def z2_realign(rho, dA, dB):
    """Independent route (Penington-Walter-Witteveen Eq. 2.6): Z = Tr[(R^dag R)^2],
    R[(a,a'),(b,b')] = rho(a b; a' b')."""
    def cj(z):
        return z.conjugate() if hasattr(z, 'conjugate') and not isinstance(z, Fraction) else z
    rows = [(a, a2) for a in range(dA) for a2 in range(dA)]
    cols = [(b, b2) for b in range(dB) for b2 in range(dB)]
    R = [[rho[(a, b, a2, b2)] for (b, b2) in cols] for (a, a2) in rows]
    nC = len(cols)
    G = [[sum(cj(R[k][i]) * R[k][j] for k in range(len(rows))) for j in range(nC)] for i in range(nC)]
    return sum(G[i][j] * G[j][i] for i in range(nC) for j in range(nC))


def purities(rho, dA, dB):
    """E_A, E_B, E_C(=Tr rho_AB^2) from rho_AB (pure global state)."""
    rA = {(a, a2): sum(rho[(a, b, a2, b)] for b in range(dB)) for a in range(dA) for a2 in range(dA)}
    rB = {(b, b2): sum(rho[(a, b, a, b2)] for a in range(dA)) for b in range(dB) for b2 in range(dB)}
    EA = sum(rA[(a, a2)] * rA[(a2, a)] for a in range(dA) for a2 in range(dA))
    EB = sum(rB[(b, b2)] * rB[(b2, b)] for b in range(dB) for b2 in range(dB))
    EC = sum(rho[(a, b, a2, b2)] * rho[(a2, b2, a, b)]
             for a in range(dA) for b in range(dB) for a2 in range(dA) for b2 in range(dB))
    return EA, EB, EC


def z_n3_direct(rho, dA, dB):
    """n=3, q=3 replica sum on a 3x3 torus of replicas (i,j): g_A shifts i, g_B shifts j, g_C = e.
    Z3 = sum prod_{i,j} rho(a_ij b_ij ; a_{i+1,j} b_{i,j+1}).  Brute force (use only for 1 mode each)."""
    idx = [(i, j) for i in range(3) for j in range(3)]
    Z = 0
    for avals in product(range(dA), repeat=9):
        a = dict(zip(idx, avals))
        # sum over b can be organised column by column, but brute force is fine for dA=dB=2
        for bvals in product(range(dB), repeat=9):
            b = dict(zip(idx, bvals))
            t = 1
            for (i, j) in idx:
                t *= rho[(a[(i, j)], b[(i, j)], a[((i + 1) % 3, j)], b[(i, (j + 1) % 3)])]
                if t == 0:
                    break
            Z += t
    return Z


def renyi3_purity(rho, dA, dB):
    """Tr rho_A^3, Tr rho_B^3, Tr rho_AB^3 (exact)."""
    import itertools
    rA = [[sum(rho[(a, b, a2, b)] for b in range(dB)) for a2 in range(dA)] for a in range(dA)]
    rB = [[sum(rho[(a, b, a, b2)] for a in range(dA)) for b2 in range(dB)] for b in range(dB)]
    def tr3(M):
        n = len(M)
        return sum(M[i][j] * M[j][k] * M[k][i] for i in range(n) for j in range(n) for k in range(n))
    D = dA * dB
    RAB = [[rho[(i // dB, i % dB, j // dB, j % dB)] for j in range(D)] for i in range(D)]
    return tr3(rA), tr3(rB), tr3(RAB)


# ---------------------------------------------------------------- fermionic reordering
def reorder_state(psi, M, order):
    """Express the state in a new mode order.  order[k] = old mode placed at new position k.
    Sign = (-1)^{# inversions among occupied modes} (normal-ordering of creation operators)."""
    out = [0] * (2 ** M)
    for idx in range(2 ** M):
        amp = psi[idx]
        if amp == 0:
            continue
        occ = [(idx >> (M - 1 - m)) & 1 for m in range(M)]  # occ[old mode]
        occupied_new = [order[k] for k in range(M) if occ[order[k]]]  # old labels in new order
        inv = sum(1 for i in range(len(occupied_new)) for j in range(i + 1, len(occupied_new))
                  if occupied_new[i] > occupied_new[j])
        new_idx = sum(occ[order[k]] << (M - 1 - k) for k in range(M))
        out[new_idx] = -amp if inv % 2 else amp
    return out


def parity_of(idx):
    return bin(idx).count('1') % 2


# ---------------------------------------------------------------- numeric: Majoranas, covariance
_X = np.array([[0, 1], [1, 0]], dtype=complex)
_Y = np.array([[0, -1j], [1j, 0]], dtype=complex)
_Zm = np.array([[1, 0], [0, -1]], dtype=complex)
_I = np.eye(2, dtype=complex)


def kron_all(ms):
    out = np.array([[1.0 + 0j]])
    for m in ms:
        out = np.kron(out, m)
    return out


def majoranas(M):
    g = []
    for j in range(M):
        g.append(kron_all([_Zm] * j + [_X] + [_I] * (M - j - 1)))
        g.append(kron_all([_Zm] * j + [_Y] + [_I] * (M - j - 1)))
    return g


def covariance(psi, gam):
    """Manuscript convention Gam[mu,nu] = -(i/2)<[g_mu, g_nu]> (real antisymmetric)."""
    n = len(gam)
    G = np.zeros((n, n))
    for m in range(n):
        for k in range(n):
            if m != k:
                op = gam[m] @ gam[k] - gam[k] @ gam[m]
                G[m, k] = np.real(-0.5j * np.vdot(psi, op @ psi))
    return G


def gaussian_state_from_cov(G, gam):
    """Ground state of H = (i/4) sum G[mu,nu] g_mu g_nu (unique for G^2=-1); returns unit vector."""
    n = len(gam)
    H = sum(0.25j * G[m, k] * gam[m] @ gam[k] for m in range(n) for k in range(n) if m != k)
    H = 0.5 * (H + H.conj().T)
    w, v = np.linalg.eigh(H)
    assert w[1] - w[0] > 1e-8, "degenerate ground state"
    return v[:, 0]


def haar_orthogonal(n, rng, det_sign=+1):
    Q, R = np.linalg.qr(rng.normal(size=(n, n)))
    Q = Q @ np.diag(np.sign(np.diag(R)))
    if np.linalg.det(Q) * det_sign < 0:
        Q[:, 0] = -Q[:, 0]
    return Q


def vacuum_cov(M):
    G = np.zeros((2 * M, 2 * M))
    for j in range(M):
        G[2 * j, 2 * j + 1] = 1.0
        G[2 * j + 1, 2 * j] = -1.0
    return G


def random_gaussian(MA, MB, MC, rng, sector=+1):
    M = MA + MB + MC
    O = haar_orthogonal(2 * M, rng, det_sign=sector)
    return O @ vacuum_cov(M) @ O.T


# ---------------------------------------------------------------- numeric multi-entropy
def rhoAB_np(psi, MA, MB, MC):
    dA, dB, dC = 2 ** MA, 2 ** MB, 2 ** MC
    T = psi.reshape(dA * dB, dC)
    return T @ T.conj().T  # indices (a*dB+b, a'*dB+b')


def z2_np(rho, dA, dB):
    R = rho.reshape(dA, dB, dA, dB).transpose(0, 2, 1, 3).reshape(dA * dA, dB * dB)
    G = R.conj().T @ R
    return float(np.real(np.trace(G @ G)))


def z2_np_direct(rho, dA, dB):
    r = rho.reshape(dA, dB, dA, dB)
    # Z = sum r[a1,b1,a2,b3] r[a2,b2,a1,b4] r[a3,b3,a4,b1] r[a4,b4,a3,b2]
    # a1=i b1=j a2=k b3=l b2=m b4=n a3=o a4=p
    return float(np.real(np.einsum('ijkl,kmin,olpj,pnom->', r, r, r, r, optimize=True)))


def purities_np(rho, dA, dB):
    r = rho.reshape(dA, dB, dA, dB)
    rA = np.einsum('ibjb->ij', r)
    rB = np.einsum('aiaj->ij', r)
    return (float(np.real(np.trace(rA @ rA))), float(np.real(np.trace(rB @ rB))),
            float(np.real(np.trace(rho @ rho))))


def gm2_np(psi, MA, MB, MC):
    rho = rhoAB_np(psi, MA, MB, MC)
    Z = z2_np(rho, 2 ** MA, 2 ** MB)
    EA, EB, EC = purities_np(rho, 2 ** MA, 2 ** MB)
    return -0.5 * np.log(Z / (EA * EB * EC)), Z, (EA, EB, EC)


# ---------------------------------------------------------------- manuscript Theorem 1 formulas
def thm1_det_Z(G, MA, MB):
    """Z = 2^{-2(MA+MB)} det [[I - P_A G, -P_B G], [-P_B G, I + P_A G]] with G = Gam restricted to AB."""
    N = 2 * (MA + MB)
    g = G[:N, :N]
    PA = np.diag([1.0] * (2 * MA) + [0.0] * (2 * MB))
    PB = np.diag([0.0] * (2 * MA) + [1.0] * (2 * MB))
    I = np.eye(N)
    L = np.block([[I - PA @ g, -PB @ g], [-PB @ g, I + PA @ g]])
    return 2.0 ** (-2 * (MA + MB)) * np.linalg.det(L)


def thm1_schur_ratio(G, MA, MB):
    nA, nB = 2 * MA, 2 * MB
    GAA = G[:nA, :nA]; GAB = G[:nA, nA:nA + nB]; GBB = G[nA:nA + nB, nA:nA + nB]
    K = GAB.T @ np.linalg.solve(np.eye(nA) + GAA, GAB)
    I = np.eye(nB)
    num = np.linalg.det(np.block([[I, -GBB - K], [-GBB + K.T, I]]))
    den = np.linalg.det(I + GBB) * np.linalg.det(I + GBB + K)
    return num / den


def purity_from_cov(G, idx):
    sub = G[np.ix_(idx, idx)]
    return 2.0 ** (-len(idx) // 2) * np.linalg.det(np.eye(len(idx)) + sub)

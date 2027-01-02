"""X4 t05: end-to-end state-vector test of Theorem M's conclusion, independent of the determinant formula.
For random pure Gaussian states on (n_A, 1, n_C): GM2 from the state vector (paper 03's literal
four-replica contraction, main.tex:32) versus GM2 of the (1,1,2) state obtained by purifying Theorem M's
Gamma1 (also computed from its state vector). Also: the one-mode party placed first, second or third
(party symmetry used by Theorem M's corollary), and the W-state control 81/125.
State vectors: top eigenvector of sum_ab Gamma_ab i gamma_a gamma_b (Jordan-Wigner), covariance verified."""
import sys
import numpy as np
from functools import reduce
from x4lib import rand_orth, normal_form, one_mode, ratio, opnorm

rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 5505)
Xp = np.array([[0, 1], [1, 0]], dtype=complex)
Yp = np.array([[0, -1j], [1j, 0]], dtype=complex)
Zp = np.array([[1, 0], [0, -1]], dtype=complex)
I2 = np.eye(2, dtype=complex)


def majoranas(M):
    g = []
    for j in range(M):
        pre = [Zp] * j
        post = [I2] * (M - j - 1)
        g.append(reduce(np.kron, pre + [Xp] + post))
        g.append(reduce(np.kron, pre + [Yp] + post))
    return g


_mcache = {}


def state_from_cov(Gfull):
    M = Gfull.shape[0] // 2
    if M not in _mcache:
        _mcache[M] = majoranas(M)
    g = _mcache[M]
    H = np.zeros((2 ** M, 2 ** M), dtype=complex)
    for a in range(2 * M):
        for b in range(2 * M):
            if a != b and Gfull[a, b] != 0:
                H += Gfull[a, b] * 1j * g[a] @ g[b]
    w, V = np.linalg.eigh(H)
    psi = V[:, -1]
    # covariance check: Gamma_ab = <(i/2)[g_a, g_b]>
    C = np.zeros_like(Gfull)
    for a in range(2 * M):
        for b in range(2 * M):
            if a != b:
                C[a, b] = np.real(psi.conj() @ (0.5j * (g[a] @ g[b] - g[b] @ g[a])) @ psi)
    err = np.abs(C - Gfull).max()
    return psi, err, w[-1] - w[-2]


def gm2_from_psi(psi, nA, nB, nC):
    dA, dB, dC = 2 ** nA, 2 ** nB, 2 ** nC
    T = psi.reshape(dA, dB, dC)
    rho = np.einsum('abc,xyc->abxy', T, T.conj())       # rho_AB[a,b,a',b']
    Z = np.einsum('pqrs,rtpu,vswq,wuvt->', rho, rho, rho, rho).real
    rA = np.einsum('abc,xbc->ax', T, T.conj()); rB = np.einsum('abc,ayc->by', T, T.conj())
    rC = np.einsum('abc,abz->cz', T, T.conj())
    EA, EB, EC = [np.real(np.trace(r @ r)) for r in (rA, rB, rC)]
    return -0.5 * np.log(Z / (EA * EB * EC)), Z / (EA * EB * EC)


def purify(G):
    """pure covariance on system + ancilla (one ancilla mode per system mode)."""
    n2 = G.shape[0]
    # real normal form of antisymmetric G: G = O (sum mu_k J) O^T
    Hm = 1j * G
    w, V = np.linalg.eigh(Hm)
    # positive eigenvalues mu with eigenvectors v: G v = -i mu v -> real basis (Re v, Im v) gives block -mu J
    idx = np.where(w > 0)[0]
    if len(idx) != n2 // 2:
        # zero eigenvalues: fall back to real Schur
        from scipy.linalg import schur
        T, O = schur(G, output='real')
        mus = np.array([T[2 * k, 2 * k + 1] for k in range(n2 // 2)])
    else:
        cols = []
        mus = []
        for i in idx:
            v = V[:, i]
            e1 = np.sqrt(2) * v.real; e2 = np.sqrt(2) * v.imag
            cols += [e2, e1]          # in basis (e2, e1): block = +mu J
            mus.append(w[i])
        O = np.array(cols).T
        mus = np.array(mus)
    D = O.T @ G @ O
    assert np.abs(D - normal_form(mus)).max() < 1e-10, np.abs(D - normal_form(mus)).max()
    nu = np.sqrt(np.clip(1 - mus ** 2, 0, None))
    Dn = np.kron(np.diag(nu), np.eye(2))
    Dm = normal_form(mus)
    Big = np.block([[Dm, Dn], [-Dn, -Dm]])
    Ob = np.block([[O, np.zeros_like(O)], [np.zeros_like(O), np.eye(n2)]])
    Gp = Ob @ Big @ Ob.T
    assert np.abs(Gp @ Gp + np.eye(2 * n2)).max() < 1e-10
    return Gp


def permute_modes(Gfull, order):
    """fermionic relabelling: new mode i = old mode order[i] (moves Majorana pairs)."""
    idx = []
    for m in order:
        idx += [2 * m, 2 * m + 1]
    return Gfull[np.ix_(idx, idx)]


# control: W state (1,1,1), covariance from the state itself
M = 3
g = majoranas(M)
psiW = np.zeros(8, dtype=complex); psiW[[4, 2, 1]] = 1 / np.sqrt(3)   # |100>, |010>, |001>
print('W-state control: ratio =', round(gm2_from_psi(psiW, 1, 1, 1)[1], 12), ' (81/125 =', 81 / 125, ')')

worst_state = 0.0; worst_formula = 0.0; worst_perm = 0.0; worst_cov = 0.0; minGM = np.inf; n = 0
parts = [(1, 1, 2), (2, 1, 1), (2, 1, 2), (2, 1, 3), (3, 1, 1), (3, 1, 2), (3, 1, 4), (2, 1, 5)]
for trial in range(240):
    nA, nB, nC = parts[trial % len(parts)]
    Mtot = nA + nB + nC
    O = rand_orth(2 * Mtot, rng)
    Gfull = O @ normal_form(np.ones(Mtot)) @ O.T
    psi, err, gapH = state_from_cov(Gfull)
    worst_cov = max(worst_cov, err)
    gm, r_state = gm2_from_psi(psi, nA, nB, nC)
    GAB = Gfull[:2 * (nA + nB), :2 * (nA + nB)]
    r_formula = ratio(GAB, nA)
    worst_formula = max(worst_formula, abs(r_formula - r_state) / r_state)
    # Theorem M: one-mode Gamma1, purified to (1,1,2)
    G1, tau, P, b, gp = one_mode(GAB, nA)
    if G1 is None:
        continue
    G1p = purify(G1)
    psi1, err1, _ = state_from_cov(G1p)
    worst_cov = max(worst_cov, err1)
    gm1, r1 = gm2_from_psi(psi1, 1, 1, 2)
    worst_state = max(worst_state, abs(gm1 - gm))
    minGM = min(minGM, gm)
    n += 1
    # party symmetry: put the one-mode party B first or last (fermionic relabelling), same GM2
    if trial % 4 == 0:
        modesA = list(range(nA)); modesB = [nA]; modesC = list(range(nA + 1, Mtot))
        for order, dims in [(modesB + modesA + modesC, (1, nA, nC)), (modesA + modesC + modesB, (nA, nC, 1)),
                            (modesC + modesB + modesA, (nC, 1, nA))]:
            Gp_ = permute_modes(Gfull, order)
            psi_p, errp, _ = state_from_cov(Gp_)
            gmp, _ = gm2_from_psi(psi_p, *dims)
            worst_perm = max(worst_perm, abs(gmp - gm))

print(f'{n} states in partitions {parts}')
print(f'  covariance of every built state vector matches its target to {worst_cov:.1e}')
print(f'  ratio formula vs state-vector ratio (original states): max rel diff {worst_formula:.1e}')
print(f"  GM2(original state) vs GM2(purified Theorem-M (1,1,2) state), both from state vectors: max |diff| {worst_state:.1e}")
print(f'  one-mode party moved to each position by fermionic relabelling: max |GM2 diff| {worst_perm:.1e}')
print(f'  least GM2 seen {minGM:.3e}')

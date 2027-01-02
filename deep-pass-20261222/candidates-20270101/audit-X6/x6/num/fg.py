"""X6 referee library (own code). Fermionic Gaussian states: covariance, state vectors, GM2 three ways.
Conventions: Majoranas c_{2j-1}=Z..Z X, c_{2j}=Z..Z Y (Jordan-Wigner, modes ordered A,B,C), G[j,k] = -i<c_j c_k> (j!=k).
The vacuum has G = direct sum of [[0,1],[-1,0]]."""
import numpy as np
from functools import reduce
from itertools import permutations

I2 = np.eye(2); X = np.array([[0, 1], [1, 0]], complex); Y = np.array([[0, -1j], [1j, 0]]); Zp = np.diag([1., -1.]).astype(complex)
E2 = np.array([[0., 1.], [-1., 0.]])

def haar_orth(n, rng):
    q, r = np.linalg.qr(rng.standard_normal((n, n)))
    return q * np.sign(np.diag(r))

def vac(N):
    return np.kron(np.eye(N), E2)

def rand_pure(N, rng):
    Q = haar_orth(2 * N, rng)
    return Q @ vac(N) @ Q.T

def majoranas(N):
    cs = []
    for j in range(N):
        for P in (X, Y):
            ops = [Zp] * j + [P] + [I2] * (N - j - 1)
            cs.append(reduce(np.kron, ops))
    return cs

_MCACHE = {}
def state_from_cov(G):
    """ground state of i sum G_jk c_j c_k (eigenvalue -2N); returns psi and the check value"""
    N = G.shape[0] // 2
    if N not in _MCACHE:
        _MCACHE[N] = majoranas(N)
    cs = _MCACHE[N]
    H = np.zeros((2 ** N, 2 ** N), complex)
    for j in range(2 * N):
        for k in range(2 * N):
            if j != k and G[j, k] != 0:
                H += 1j * G[j, k] * (cs[j] @ cs[k])
    w, v = np.linalg.eigh(H)
    return v[:, 0], w[0], w[1]

def cov_from_state(psi, N):
    if N not in _MCACHE:
        _MCACHE[N] = majoranas(N)
    cs = _MCACHE[N]
    G = np.zeros((2 * N, 2 * N))
    for j in range(2 * N):
        for k in range(2 * N):
            if j != k:
                G[j, k] = (-1j * np.vdot(psi, cs[j] @ cs[k] @ psi)).real
    return G

def gm2_statevector(psi, nA, nB, nC, check_einsum=False):
    """GM2 from the state vector: rho_AB, realignment R, Z = Tr (R^*R)^2, purities"""
    dA, dB, dC = 2 ** nA, 2 ** nB, 2 ** nC
    T = psi.reshape(dA, dB, dC)
    rho = np.einsum('abc,xyc->abxy', T, T.conj())          # rho[a,b,a',b']
    R = rho.transpose(0, 2, 1, 3).reshape(dA * dA, dB * dB)  # rows (a,a'), cols (b,b')
    RR = R.conj().T @ R
    Z = np.trace(RR @ RR).real
    rA = np.einsum('abxb->ax', rho); rB = np.einsum('abay->by', rho)
    EA = np.trace(rA @ rA).real; EB = np.trace(rB @ rB).real
    rAB = rho.reshape(dA * dB, dA * dB); EC = np.trace(rAB @ rAB).real
    out = dict(Z=Z, EA=EA, EB=EB, EC=EC, gm2=-0.5 * np.log(Z / (EA * EB * EC)))
    if check_einsum:  # the replica contraction written out: gA=(12)(34), gB=(13)(24), gC=e
        Z2 = np.einsum('ABCD,CEAF,GDHB,HFGE->', rho, rho, rho, rho).real
        out['Z_replica'] = Z2
    return out

def split(G, nA, nB):
    a, b = 2 * nA, 2 * nB
    return G[:a, :a], G[:a, a:a + b], G[a:a + b, a:a + b]

def ratio_thm1(Gab, nA):
    """Z/(EA EB EC) from Theorem 1 (O form): det(1-G) det(1/2(1+O_A O_A^T)) / (det(1-X) det(1-W))"""
    a = 2 * nA; n2 = Gab.shape[0]
    I = np.eye(n2)
    O = (I + Gab) @ np.linalg.inv(I - Gab)
    OA = O[:a, :a]
    num = np.linalg.det(I - Gab) * np.linalg.det(0.5 * (np.eye(a) + OA @ OA.T))
    den = np.linalg.det(np.eye(a) - Gab[:a, :a]) * np.linalg.det(np.eye(n2 - a) - Gab[a:, a:])
    return num / den

def ratio_U(Gab, nA):
    """the same from the U form of the task statement: det(1+UU^T)/(det(1+W) det(1-U))"""
    a = 2 * nA
    Xm, Ym, Wm = Gab[:a, :a], Gab[:a, a:], Gab[a:, a:]
    U = Wm - Ym.T @ np.linalg.solve(np.eye(a) - Xm, Ym)
    b = Wm.shape[0]
    return np.linalg.det(np.eye(b) + U @ U.T) / (np.linalg.det(np.eye(b) + Wm) * np.linalg.det(np.eye(b) - U))

def gm2_cov(G, nA, nB):
    Gab = G[:2 * (nA + nB), :2 * (nA + nB)]
    return -0.5 * np.log(ratio_thm1(Gab, nA))

def sq(M):
    return float(np.sum(M * M))

def rhs_S(G, nA, nB, nC):
    """the right side of Theorem 2(a): |G_AB G_BC|^2 + |G_BC G_CA|^2 + |G_CA G_AB|^2 (sum of squared entries)"""
    a, b = 2 * nA, 2 * nB
    A = slice(0, a); B = slice(a, a + b); C = slice(a + b, None)
    return sq(G[A, B] @ G[B, C]) + sq(G[B, C] @ G[C, A]) + sq(G[C, A] @ G[A, B])

def rhs_S_from_Gab(Gab, nA):
    """the same, from the AB block alone (it depends on K only through KK^T = 1 - G^T G)"""
    a = 2 * nA; n2 = Gab.shape[0]
    D = np.eye(n2) - Gab.T @ Gab
    GtG = Gab.T @ Gab
    Yab = Gab[:a, a:]; Yba = Gab[a:, :a]
    return sq(GtG[:a, a:]) + float(np.trace(Yba.T @ D[a:, a:] @ Yba)) + float(np.trace(Yab.T @ D[:a, :a] @ Yab))

def permute_parties(G, sizes, order):
    """reorder the parties (and so the Jordan-Wigner order) of a full covariance"""
    idx = []
    starts = np.cumsum([0] + [2 * s for s in sizes])
    for p in order:
        idx += list(range(starts[p], starts[p + 1]))
    idx = np.array(idx)
    return G[np.ix_(idx, idx)], [sizes[p] for p in order]

def gm2_all_orders(G, sizes):
    vals = []
    for order in permutations(range(3)):
        Gp, s = permute_parties(G, sizes, order)
        vals.append(gm2_cov(Gp, s[0], s[1]))
    return np.array(vals)

def purify(Gab, nC=None):
    """a pure covariance of A,B,C with the given AB block; C gets 2n Majoranas unless nC is given (then rank must fit)"""
    n2 = Gab.shape[0]
    D = np.eye(n2) - Gab.T @ Gab
    w, V = np.linalg.eigh((D + D.T) / 2)
    w = np.clip(w, 0, None)
    K = V @ np.diag(np.sqrt(w)) @ V.T          # K K^T = D, K commutes with Gab
    Gc = -Gab                                    # the standard doubling [[G, K],[-K, -G]], K = (1 - G^T G)^(1/2)
    Gfull = np.block([[Gab, K], [-K.T, Gc]])
    if nC is not None and 2 * nC < n2:
        raise ValueError('nC too small for this generic purification')
    if nC is not None and 2 * nC > n2:
        extra = 2 * nC - n2
        Gfull = np.block([[Gfull, np.zeros((Gfull.shape[0], extra))], [np.zeros((extra, Gfull.shape[0])), vac(extra // 2)]])
    return Gfull

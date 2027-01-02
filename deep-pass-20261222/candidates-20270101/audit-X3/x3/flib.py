# X3 auditor library (own code). Builds on fermi.py from audit X1 (explicit Majorana matrices,
# Gaussian states as ground states of random quadratic Hamiltonians in a chosen parity sector).
import itertools, numpy as np
from fractions import Fraction
from fermi import majoranas, parity_op, gaussian_ground, covariance

def Z_literal(psi, dA, dB, dC):
    """Paper 03's literal four-replica index contraction (main.tex:32):
    rho_{a1 b1 c1}^{a2 b3 c1} rho_{a2 b2 c2}^{a1 b4 c2} rho_{a3 b3 c3}^{a4 b1 c3} rho_{a4 b4 c4}^{a3 b2 c4},
    rho_{ket}^{bra} = psi_ket conj(psi_bra)."""
    T = psi.reshape(dA, dB, dC); Tc = T.conj()
    return np.einsum('aei,bgi,bfj,ahj,cgk,dek,dhl,cfl->', T, Tc, T, Tc, T, Tc, T, Tc, optimize=True)

def purities_blocks(psi, dA, dB, dC):
    T = psi.reshape(dA, dB, dC)
    rA = np.einsum('abc,xbc->ax', T, T.conj()); rB = np.einsum('abc,ayc->by', T, T.conj()); rC = np.einsum('abc,abz->cz', T, T.conj())
    return [np.real(np.trace(r @ r)) for r in (rA, rB, rC)]

def Kp(G, PA, PB):
    return np.block([[PA + G, PB], [-PB, PA - G]])
def Kpp(G, PA, PB):   # roles of A and B swapped
    return np.block([[PB + G, PA], [-PA, PB - G]])
def Qp(G, PA, PB):
    N = G.shape[0]
    return np.block([[np.eye(N) - PA @ G, -PB @ G], [-PB @ G, np.eye(N) + PA @ G]])
def projs(nA, nB):
    PA = np.diag([1.0] * (2 * nA) + [0.0] * (2 * nB)); return PA, np.eye(2 * (nA + nB)) - PA

def pf(M):
    n = M.shape[0]
    if n == 0: return 1.0
    if n % 2: return 0.0
    tot = 0.0
    for j in range(1, n):
        if M[0, j] == 0: continue
        idx = [k for k in range(1, n) if k != j]
        tot += (-1) ** (j + 1) * M[0, j] * pf(M[np.ix_(idx, idx)])
    return tot

def subsets(idx):
    for r in range(len(idx) + 1):
        for c in itertools.combinations(idx, r): yield c

def gamma_tilde(maj, S, dim):
    """Hermitian Majorana monomial i^{|S|(|S|-1)/2} gamma_S (increasing order)."""
    Op = np.eye(dim, dtype=complex)
    for a in S: Op = Op @ maj[a]
    k = len(S); return (1j) ** (k * (k - 1) // 2) * Op

def random_parity_state(M, parity, rng):
    """Random (non-Gaussian) pure state with definite total parity in the JW qubit basis."""
    P = np.diag(parity_op(M)).real; s = 1 if parity == 0 else -1
    psi = (rng.normal(size=2 ** M) + 1j * rng.normal(size=2 ** M)) * (np.isclose(P, s))
    return psi / np.linalg.norm(psi)

def occ_bits(idx, M):
    # qubit basis index -> occupations n_1..n_M (mode 1 = most significant qubit, as in kron order)
    return [(idx >> (M - 1 - j)) & 1 for j in range(M)]
def bits_idx(bits):
    v = 0
    for b in bits: v = 2 * v + b
    return v

def fermionic_relabel(psi, M, order):
    """Express the same fermionic state in a new mode order: new mode k = old mode order[k].
    psi_new(m) = sign * psi(n), m_k = n_{order[k]}, sign = sign of reordering the occupied creation
    operators from new order to old order."""
    out = np.zeros_like(psi)
    for i in range(2 ** M):
        n = occ_bits(i, M)
        m = [n[order[k]] for k in range(M)]
        occ_new_seq = [order[k] for k in range(M) if m[k] == 1]   # old labels in new order
        # sign of permutation sorting occ_new_seq
        s = 1; a = list(occ_new_seq)
        for x in range(len(a)):
            for y in range(x + 1, len(a)):
                if a[x] > a[y]: s = -s
        out[bits_idx(m)] += s * psi[i]
    return out

def qubit_regroup(psi, M, order):
    """Plain qubit permutation (no signs): new qubit k = old qubit order[k]."""
    T = psi.reshape([2] * M)
    return np.transpose(T, order).reshape(-1)

# exact arithmetic helpers
def pf_exact(M):
    n = len(M)
    if n == 0: return Fraction(1)
    if n % 2: return Fraction(0)
    tot = Fraction(0)
    for j in range(1, n):
        if M[0][j] == 0: continue
        idx = [k for k in range(1, n) if k != j]
        sub = [[M[r][c] for c in idx] for r in idx]
        tot += (-1) ** (j + 1) * M[0][j] * pf_exact(sub)
    return tot
def det_exact(A):
    A = [[Fraction(x) for x in row] for row in A]; n = len(A); d = Fraction(1)
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c] != 0), None)
        if p is None: return Fraction(0)
        if p != c: A[c], A[p] = A[p], A[c]; d = -d
        d *= A[c][c]
        for r in range(c + 1, n):
            if A[r][c] != 0:
                f = A[r][c] / A[c][c]
                A[r] = [A[r][k] - f * A[c][k] for k in range(n)]
    return d
def inv_exact(A):
    n = len(A); Mx = [[Fraction(x) for x in row] + [Fraction(int(i == j)) for j in range(n)] for i, row in enumerate(A)]
    for c in range(n):
        p = next(r for r in range(c, n) if Mx[r][c] != 0)
        Mx[c], Mx[p] = Mx[p], Mx[c]
        pv = Mx[c][c]; Mx[c] = [x / pv for x in Mx[c]]
        for r in range(n):
            if r != c and Mx[r][c] != 0:
                f = Mx[r][c]; Mx[r] = [Mx[r][k] - f * Mx[c][k] for k in range(2 * n)]
    return [row[n:] for row in Mx]
def matmul_exact(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

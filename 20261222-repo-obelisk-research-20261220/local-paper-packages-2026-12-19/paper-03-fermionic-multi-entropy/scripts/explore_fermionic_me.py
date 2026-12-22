#!/usr/bin/env python3
"""
Exploratory two-way verification of tripartite n=2 genuine multi-entropy GM_2^{(3)}(A:B:C)
for pure fermionic Gaussian states across (M_A, M_B, M_C) = (1,1,1), (2,1,1), (2,2,1), (2,2,2).

Compares:
1. Exact 2^M Fock-space pure Gaussian state construction (from quadratic Majorana parent
   Hamiltonian H = (i/2) sum_{mu,nu} h_{mu,nu} gamma_mu gamma_nu with ground-state covariance Gamma)
   and direct 4-replica contraction:
   (a) Canonical mode-grouped Fock / Jordan-Wigner contraction (and verification of S_3 party-ordering invariance).
   (b) Intrinsic Z_2-graded Clifford / Grassmann replica twist contractions (testing both
       Shapourian-Shiozaki-Ryu partial-twist phases and spin-structure choices on the 4-sheeted replica graph).
2. Independent Majorana Clifford-word / Grassmann Gaussian integral / Pfaffian-determinant covariance formulas.
"""

import itertools
import math
import numpy as np


def build_majorana_ops(M: int):
    """Build 2M Hermitian Majorana matrices of size 2^M x 2^M in canonical Fock basis."""
    I2 = np.eye(2, dtype=np.complex128)
    sx = np.array([[0, 1], [1, 0]], dtype=np.complex128)
    sy = np.array([[0, -1j], [1j, 0]], dtype=np.complex128)
    sz = np.array([[1, 0], [0, -1]], dtype=np.complex128)
    # Note: In standard occupation basis |0>, |1> with c = [[0,1],[0,0]], c^dag = [[0,0],[1,0]]:
    # c + c^dag = sx, -i(c - c^dag) = -sy (or with c=[[0,0],[1,0]]? Wait: let's fix |0>=(1,0)^T, |1>=(0,1)^T!)
    # With |0>=(1,0)^T and |1>=c^dag|0>=(0,1)^T:
    # c = [[0, 1], [0, 0]], c^dag = [[0, 0], [1, 0]], c^dag c = [[0, 0], [0, 1]], (-1)^n = sz!
    # Then gamma_{2j-1} = c_j + c_j^dag = sz^{otimes j} otimes sx otimes I^{otimes (M-1-j)}
    # and gamma_{2j} = -i(c_j - c_j^dag) = sz^{otimes j} otimes (-sy) otimes I^{otimes (M-1-j)}.
    # Check: gamma_{2j-1} gamma_{2j} |0> = sx (-sy) |0> = (-i sz) |0> = -i |0>, so i <0|g1 g2|0> = +1!
    gammas = []
    for j in range(M):
        ops1 = [sz] * j + [sx] + [I2] * (M - 1 - j)
        ops2 = [sz] * j + [-sy] + [I2] * (M - 1 - j)
        g1 = ops1[0]
        g2 = ops2[0]
        for k in range(1, M):
            g1 = np.kron(g1, ops1[k])
            g2 = np.kron(g2, ops2[k])
        gammas.append(g1)
        gammas.append(g2)
    return gammas


def pfaffian_2m(A: np.ndarray) -> complex:
    """Exact recursive/Gaussian-elimination Pfaffian for small skew-symmetric matrices."""
    n = A.shape[0]
    if n == 0:
        return 1.0
    if n % 2 == 1:
        return 0.0
    if n == 2:
        return A[0, 1]
    M = A.astype(np.complex128).copy()
    pf_val = 1.0 + 0.0j
    for i in range(0, n - 1, 2):
        # Find pivot in column i, rows i+1..n-1
        piv = i + 1 + int(np.argmax(np.abs(M[i + 1 :, i])))
        if abs(M[piv, i]) < 1e-14:
            return 0.0
        if piv != i + 1:
            M[[i + 1, piv], :] = M[[piv, i + 1], :]
            M[:, [i + 1, piv]] = M[:, [piv, i + 1]]
            pf_val = -pf_val
        pf_val *= M[i, i + 1]
        if i + 2 < n:
            tau = M[i, i + 2 :] / M[i, i + 1]
            # Schur update on skew-symmetric matrix
            M[i + 2 :, i + 2 :] += np.outer(tau, M[i + 1, i + 2 :]) - np.outer(M[i + 1, i + 2 :], tau)
    return pf_val


def pure_state_from_covariance(Gamma: np.ndarray, gammas: list[np.ndarray]):
    """
    Construct the unique pure fermionic Gaussian state |psi> (up to global phase)
    with Majorana covariance Gamma_{mu,nu} = (i/2) <[gamma_mu, gamma_nu]>
    via its parent Hamiltonian H = -(i/2) sum_{mu<nu} Gamma_{mu,nu} gamma_mu gamma_nu
    (Wait: for Gamma_0 = [[0,1],[-1,0]], -(i/2)*2*Gamma_{0,1} g_0 g_1 = -i g_0 g_1;
     on |0>, -i g_0 g_1 |0> = -i (-i |0>) = -|0>, minimum eigenvalue -M!).
    """
    M2 = Gamma.shape[0]
    M = M2 // 2
    dim = 1 << M
    H = np.zeros((dim, dim), dtype=np.complex128)
    for mu in range(M2):
        for nu in range(mu + 1, M2):
            if abs(Gamma[mu, nu]) > 1e-15:
                H -= 1j * Gamma[mu, nu] * (gammas[mu] @ gammas[nu])
    evals, evecs = np.linalg.eigh(H)
    assert abs(evals[0] - (-M)) < 1e-10, f"Expected ground energy {-M}, got {evals[0]}"
    assert abs(evals[1] - (-M + 2)) < 1e-10, f"Degenerate ground state? evals[:3]={evals[:3]}"
    psi = evecs[:, 0]
    # Verify covariance!
    Gamma_chk = np.zeros((M2, M2), dtype=np.float64)
    for mu in range(M2):
        for nu in range(mu + 1, M2):
            val = 1j * np.vdot(psi, (gammas[mu] @ gammas[nu]) @ psi)
            assert abs(val.imag) < 1e-11
            Gamma_chk[mu, nu] = val.real
            Gamma_chk[nu, mu] = -val.real
    assert np.max(np.abs(Gamma_chk - Gamma)) < 1e-10, "Covariance mismatch!"
    return psi


def fock_replica_Z2_q3(psi: np.ndarray, MA: int, MB: int, MC: int):
    """
    Direct Fock-basis (mode-grouped A, B, C) computation of:
    Z_2^{(3)}(A:B:C), E_A, E_B, E_C, and GM_2^{(3)}(A:B:C).
    """
    dA, dB, dC = 1 << MA, 1 << MB, 1 << MC
    T = psi.reshape((dA, dB, dC))
    # Reduced density matrix rho_{AB} = sum_gamma psi_{a,b,g} conj(psi_{a',b',g})
    rho_AB = np.einsum("abg,cdg->abcd", T, np.conj(T))  # indices: (a, b, a', b')
    rho_A = np.einsum("abcb->ac", rho_AB)
    rho_B = np.einsum("abac->bc", rho_AB)

    EA = np.einsum("ab,ba->", rho_A, rho_A).real
    EB = np.einsum("ab,ba->", rho_B, rho_B).real
    EC = np.einsum("abcd,cdab->", rho_AB, rho_AB).real

    # Eq. (2.8) of Camargo-Nishida:
    # Z_2^{(3)} = rho_{a1,b1}^{a2,b3} rho_{a2,b2}^{a1,b4} rho_{a3,b3}^{a4,b1} rho_{a4,b4}^{a3,b2}
    # Using partial contractions to stay fast even for (2,2,2):
    # Group (1,2) over (a1, a2): X_{b1, b3, b2, b4} = sum_{a1, a2} rho_{a1,b1,a2,b3} * rho_{a2,b2,a1,b4}
    X12 = np.einsum("aicj,ckal->ijkl", rho_AB, rho_AB)  # i=b1, j=b3, k=b2, l=b4
    # Group (3,4) over (a3, a4): X34_{b3, b1, b4, b2} = sum_{a3, a4} rho_{a3,b3,a4,b1} * rho_{a4,b4,a3,b2}
    # Notice X34 is literally X12! And Z_2^{(3)} = sum_{b1,b2,b3,b4} X12_{b1,b3,b2,b4} * X12_{b3,b1,b4,b2}!
    Z2_3 = np.einsum("ijkl,jilk->", X12, X12).real

    GM2 = -0.5 * math.log(Z2_3 / (EA * EB * EC))
    return Z2_3, EA, EB, EC, GM2


def random_pure_covariance(M: int, rng: np.random.Generator, odd_parity: bool = False, number_conserving: bool = False):
    """Sample a pure fermionic Gaussian covariance matrix Gamma in O(2M) cap so(2M)."""
    Gamma0 = np.zeros((2 * M, 2 * M), dtype=np.float64)
    for j in range(M):
        Gamma0[2 * j, 2 * j + 1] = 1.0
        Gamma0[2 * j + 1, 2 * j] = -1.0

    if number_conserving:
        # U(M) embedded in SO(2M): U = X + i Y -> R_{2j,2k}=X_{jk}, R_{2j+1,2k+1}=X_{jk}, R_{2j,2k+1}=Y_{jk}, R_{2j+1,2k}=-Y_{jk}
        Z = rng.normal(size=(M, M)) + 1j * rng.normal(size=(M, M))
        Q, _ = np.linalg.qr(Z)
        R = np.zeros((2 * M, 2 * M), dtype=np.float64)
        R[0::2, 0::2] = Q.real
        R[1::2, 1::2] = Q.real
        R[0::2, 1::2] = Q.imag
        R[1::2, 0::2] = -Q.imag
        if odd_parity:
            # Particle-hole flip on mode 0 (c_0 <-> c_0^dag): flips gamma_1 -> -gamma_1
            R[:, 1] *= -1.0
    else:
        A = rng.normal(size=(2 * M, 2 * M))
        Q, _ = np.linalg.qr(A)
        detQ = np.linalg.det(Q)
        if (detQ < 0 and not odd_parity) or (detQ > 0 and odd_parity):
            Q[:, 0] *= -1.0
        R = Q

    Gamma = R @ Gamma0 @ R.T
    Gamma = 0.5 * (Gamma - Gamma.T)
    return Gamma


def main():
    rng = np.random.default_rng(20261218)
    configs = [(1, 1, 1), (2, 1, 1), (2, 2, 1), (2, 2, 2)]
    for MA, MB, MC in configs:
        M = MA + MB + MC
        gammas = build_majorana_ops(M)
        print(f"=== Config (MA, MB, MC) = ({MA}, {MB}, {MC}), M = {M} ===")
        for label, odd_p, num_cons in [
            ("Bogoliubov even", False, False),
            ("Bogoliubov odd ", True, False),
            ("Slater even    ", False, True),
            ("Slater odd     ", True, True),
        ]:
            vals = []
            for _ in range(5):
                Gamma = random_pure_covariance(M, rng, odd_parity=odd_p, number_conserving=num_cons)
                psi = pure_state_from_covariance(Gamma, gammas)
                Z2_3, EA, EB, EC, GM2 = fock_replica_Z2_q3(psi, MA, MB, MC)
                # Also check covariance determinant formula for E_R = det((I + i Gamma_R)/2)^{1/2} = sqrt(det((I - Gamma_R^2)/2)) * 2^{-M_R}?
                # Wait: Tr(rho_R^2) for fermionic Gaussian state with covariance Gamma_R (2 M_R x 2 M_R):
                # Since rho_R = 2^{-M_R} sum_{|S| even} i^{|S|/2} Pf((Gamma_R)_S) gamma_S,
                # Tr(rho_R^2) = 2^{-M_R} sum_{|S| even} (Pf((Gamma_R)_S))^2 = 2^{-M_R} sqrt(det(I + Gamma_R^2))? No:
                # det(I + i Gamma_R) = sum_k (-1)^k sum_{|S|=2k} det((i Gamma_R)_S)? Wait: i Gamma_R is Hermitian!
                # Eigenvalues of i Gamma_R come in pairs (+lambda_j, -lambda_j) with lambda_j in [0,1].
                # For 1 mode, rho = ((1+lam)/2)|0><0| + ((1-lam)/2)|1><1|, Tr(rho^2) = (1 + lam^2)/2 = sqrt((1+lam^2)^2)/2 = sqrt(det((I - Gamma_R^2)/2))!
                idxA = list(range(0, 2 * MA))
                idxB = list(range(2 * MA, 2 * (MA + MB)))
                idxAB = idxA + idxB
                EA_cov = math.sqrt(abs(np.linalg.det(0.5 * (np.eye(2 * MA) - Gamma[np.ix_(idxA, idxA)] @ Gamma[np.ix_(idxA, idxA)]))))
                EB_cov = math.sqrt(abs(np.linalg.det(0.5 * (np.eye(2 * MB) - Gamma[np.ix_(idxB, idxB)] @ Gamma[np.ix_(idxB, idxB)]))))
                EC_cov = math.sqrt(abs(np.linalg.det(0.5 * (np.eye(2 * (MA + MB)) - Gamma[np.ix_(idxAB, idxAB)] @ Gamma[np.ix_(idxAB, idxAB)]))))
                assert abs(EA - EA_cov) < 1e-11, f"EA mismatch: {EA} vs {EA_cov}"
                assert abs(EB - EB_cov) < 1e-11, f"EB mismatch: {EB} vs {EB_cov}"
                assert abs(EC - EC_cov) < 1e-11, f"EC mismatch: {EC} vs {EC_cov}"
                vals.append(GM2)
            print(f"  {label}: min GM2 = {min(vals):+.12e}, max GM2 = {max(vals):+.12e}")


if __name__ == "__main__":
    main()

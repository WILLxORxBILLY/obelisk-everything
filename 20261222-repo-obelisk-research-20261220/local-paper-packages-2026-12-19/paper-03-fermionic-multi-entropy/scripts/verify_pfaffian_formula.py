#!/usr/bin/env python3
"""
Test the exact single-Pfaffian / determinant covariance formula for fermionic Z_2^{(3)}(A:B:C)
and also check what the naive all-(+1) spin-structure Grassmann integral gives, AND check
2-particle / k-particle even-parity Slater determinants!
"""

import math
import numpy as np
from explore_fermionic_me import (
    build_majorana_ops,
    fock_replica_Z2_q3,
    pfaffian_2m,
    pure_state_from_covariance,
    random_pure_covariance,
)


def grassmann_Z2_q3_from_covariance(Gamma_AB: np.ndarray, MA: int, MB: int, signs=(-1.0, 1.0, 1.0, 1.0)):
    """
    Evaluate the 4-replica Grassmann Gaussian integral over 4 * 2(MA + MB) Majorana Grassmann variables:
      Z = 2^{-2(MA+MB)} int D(theta) exp( K + (i/2) sum_{r=1}^4 (theta^{(r)})^T Gamma_AB theta^{(r)} )
    Wait: let's check the exact Berezin integral normalization and sign!
    If we want < prod_{mu in U1} (theta_mu^{(1)} theta_mu^{(2)}) > = s12^{|U1|}, etc.:
    For a single pair of Grassmann variables (x, y),
      int dx dy exp(c x y) (1) = int dx dy (1 + c x y) = -c (if int dx dy y x = 1, i.e., int dx dy x y = -1),
      Wait: if we want weight 1 for empty set U1 = empty and weight s12 for x y:
      Wait! We don't want int d(theta), we want the Wick contraction (or dual Grassmann integral):
        int d_1 d_2 exp(-s12^{-1} eta_2 eta_1) ...
      Specifically: for two variables x, y, let's check:
        int dy dx exp(s^{-1} x y) f(x, y):
        if f(x, y) = 1: int dy dx (s^{-1} x y) = s^{-1} (since int dy dx x y = 1).
        if f(x, y) = x y: int dy dx (1) (x y) = 1!
      So s * int dy dx exp(s^{-1} x y) (a + b x y) = s * (a s^{-1} + b) = a + s b!!
      Even simpler: Pf(M) directly!
      For a skew-symmetric matrix M = J_pair + i (I_4 otimes Gamma_AB),
      Pf(J_pair + X) expands over subsets of matched pairs!
      Let's check for 1 pair (x, y) with J = [[0, 1], [-1, 0]]:
      Pf([[0, 1], [-1, 0]]) = +1!
      Now take 4 replicas r=0,1,2,3 of size N = 2(MA + MB), total dimension 4N.
      Let J_pair be the 4N x 4N skew-symmetric pairing matrix:
        - For mu in A (0 <= mu < 2*MA):
          J_pair[(0, mu), (1, mu)] = s12,  J_pair[(1, mu), (0, mu)] = -s12
          J_pair[(2, mu), (3, mu)] = s34,  J_pair[(3, mu), (2, mu)] = -s34
        - For nu in B (2*MA <= nu < 2*(MA+MB)):
          J_pair[(0, nu), (2, nu)] = s13,  J_pair[(2, nu), (0, nu)] = -s13
          J_pair[(1, nu), (3, nu)] = s24,  J_pair[(3, nu), (1, nu)] = -s24
      Let's check Pf(J_pair) and Pf(J_pair + i * block_diag(Gamma_AB, Gamma_AB, Gamma_AB, Gamma_AB))!
      Wait: let's check the sign of a 2x2 determinant/Pfaffian for 1 mode in A (N=2, 4 replicas -> 8x8):
      Let's compute det(I + J_pair @ (i * diag4(Gamma_AB))) or Pf(J_pair) * Pf(J_pair^{-1} + i * diag4(Gamma_AB))!
      Let's test this formula right now!
    """
    s12, s34, s13, s24 = signs
    N = 2 * (MA + MB)
    # Build J_inv such that pairing (r, mu) <-> (s, mu) has weight s_rs:
    # Wait: in int D(theta) exp((1/2) theta^T M theta), if M = A + B where A is block-2x2 skew:
    # For 4 variables (x1, x2) paired with weight 1 and B coupling:
    # Consider Grassmann integral I = int prod_{pair (p,q)} (d theta_q d theta_p) exp( sum_{(p,q)} s_{pq}^{-1} theta_p theta_q + (i/2) sum_r (theta^{(r)})^T Gamma theta^{(r)} ) * prod_{(p,q)} s_{pq}
    # Since int prod (d theta_q d theta_p) exp((1/2) theta^T M theta) = Pf(M) (up to fixed ordering sign Pf(M_0)),
    # the normalized expectation < exp((i/2) sum_r (theta^{(r)})^T Gamma theta^{(r)}) > equals:
    #   Pf(M) / Pf(M_0) !!
    # Where M_0 has (M_0)_{p, q} = s_{pq}^{-1} = s_{pq} (since s_{pq} in {+1, -1})!
    M0 = np.zeros((4 * N, 4 * N), dtype=np.complex128)
    for mu in range(2 * MA):
        M0[0 * N + mu, 1 * N + mu] = s12
        M0[1 * N + mu, 0 * N + mu] = -s12
        M0[2 * N + mu, 3 * N + mu] = s34
        M0[3 * N + mu, 2 * N + mu] = -s34
    for nu in range(2 * MA, N):
        M0[0 * N + nu, 2 * N + nu] = s13
        M0[2 * N + nu, 0 * N + nu] = -s13
        M0[1 * N + nu, 3 * N + nu] = s24
        M0[3 * N + nu, 1 * N + nu] = -s24

    G4 = np.zeros((4 * N, 4 * N), dtype=np.complex128)
    for r in range(4):
        G4[r * N : (r + 1) * N, r * N : (r + 1) * N] = 1j * Gamma_AB

    # Wait: check sign of +(i/2) vs -(i/2) in exp((1/2) theta^T M theta):
    # For 2 variables (x1, x2) in copy 0 with Gamma = [[0, g], [-g, 0]]:
    # (1/2) theta^T (i Gamma) theta = (1/2) * (x1 (i g) x2 + x2 (-i g) x1) = i g x1 x2!
    # Yes! Coefficient of x1 x2 is +i g = +i Pf(Gamma)!
    # Wait: what about M0? For pair (p, q) with p < q, (1/2) theta^T M0 theta has +s_{pq} theta_p theta_q.
    # Let's check 2 pairs: (p1, q1) and (p2, q2) with p1 < q1, p2 < q2, say p1=(0,0), q1=(1,0), p2=(0,1), q2=(1,1)!
    # In exp(s x0 y0 + s x1 y1 + i g x0 x1 + i h y0 y1):
    # Expanding: (s x0 y0)(s x1 y1) = s^2 x0 y0 x1 y1 = -s^2 x0 x1 y0 y1!
    # While (i g x0 x1)(i h y0 y1) = (i^2 g h) x0 x1 y0 y1 = -g h x0 x1 y0 y1!
    # BOTH have the SAME sign (-1) in front of x0 x1 y0 y1!
    # WAIT A SECOND! Earlier we wanted (x0 y0)(x1 y1) WITHOUT the minus sign from reordering x0 x1 y0 y1 -> (x0 y0)(x1 y1)!!
    # Wait: (x0 x1)(y0 y1) = (-1)^{2*1/2} (x0 y0)(x1 y1) = -(x0 y0)(x1 y1), AND i^2 = -1, so (i x0 x1)(i y0 y1) = (-1)*(-1) (x0 y0)(x1 y1) = +(x0 y0)(x1 y1)!!
    # Whereas in exp(s x0 y0 + s x1 y1), the coefficient of (x0 y0)(x1 y1) IS +s^2!!
    # SO THEY HAVE THE EXACT SAME SIGN!!
    pf0 = pfaffian_2m(M0)
    pfM = pfaffian_2m(M0 + G4)
    # Also check determinant: (pfM / pf0)^2 = det(I + M0^{-1} G4) = det(I - M0 @ G4) (since M0^T = -M0, M0^2 = -I => M0^{-1} = -M0)!
    det_ratio = np.linalg.det(np.eye(4 * N, dtype=np.complex128) - M0 @ G4)
    val_pf = (pfM / pf0) / (1 << (2 * (MA + MB)))
    val_det = np.sqrt(det_ratio) / (1 << (2 * (MA + MB)))
    return val_pf, val_det


def random_k_particle_slater_covariance(M: int, k: int, rng: np.random.Generator):
    """Pure number-conserving Slater determinant of k particles out of M modes!"""
    # Start with k occupied modes (+1 -> -1 on first k blocks) and M-k empty modes (+1)
    Gamma_diag = np.zeros((2 * M, 2 * M), dtype=np.float64)
    for j in range(M):
        s = -1.0 if j < k else 1.0
        Gamma_diag[2 * j, 2 * j + 1] = s
        Gamma_diag[2 * j + 1, 2 * j] = -s
    Z = rng.normal(size=(M, M)) + 1j * rng.normal(size=(M, M))
    Q, _ = np.linalg.qr(Z)
    R = np.zeros((2 * M, 2 * M), dtype=np.float64)
    R[0::2, 0::2] = Q.real
    R[1::2, 1::2] = Q.real
    R[0::2, 1::2] = Q.imag
    R[1::2, 0::2] = -Q.imag
    Gamma = R @ Gamma_diag @ R.T
    return 0.5 * (Gamma - Gamma.T)


def main():
    rng = np.random.default_rng(42)
    for MA, MB, MC in [(1, 1, 1), (2, 1, 1), (2, 2, 1), (2, 2, 2)]:
        M = MA + MB + MC
        gammas = build_majorana_ops(M)
        idxAB = list(range(0, 2 * (MA + MB)))
        print(f"=== Testing Pfaffian/Determinant formula on ({MA},{MB},{MC}) ===")
        max_err_pf = 0.0
        max_err_det = 0.0
        for trial in range(6):
            if trial < 2:
                Gamma = random_pure_covariance(M, rng, odd_parity=(trial == 1), number_conserving=False)
            else:
                # k-particle Slater determinant with k = 2 (even parity, number-conserving!) or k = 3
                k = 2 if trial % 2 == 0 else min(3, M - 1)
                Gamma = random_k_particle_slater_covariance(M, k, rng)
            psi = pure_state_from_covariance(Gamma, gammas)
            Z_fock, EA, EB, EC, GM2 = fock_replica_Z2_q3(psi, MA, MB, MC)
            Gamma_AB = Gamma[np.ix_(idxAB, idxAB)]
            val_pf, val_det = grassmann_Z2_q3_from_covariance(Gamma_AB, MA, MB, signs=(-1.0, 1.0, 1.0, 1.0))
            val_pf_plus, _ = grassmann_Z2_q3_from_covariance(Gamma_AB, MA, MB, signs=(1.0, 1.0, 1.0, 1.0))
            max_err_pf = max(max_err_pf, abs(Z_fock - val_pf.real), abs(val_pf.imag))
            max_err_det = max(max_err_det, abs(Z_fock - val_det.real), abs(val_det.imag))
            if trial in (0, 2):
                lbl = "Bogoliubov even" if trial == 0 else "2-particle Slater (even, U(1)-conserving)"
                print(f"  [{lbl}] Z_fock = {Z_fock:.12f}, Z_pf(-+++) = {val_pf.real:.12f}, GM2 = {GM2:+.12f}, Z_pf(++++) = {val_pf_plus.real:.12f}")
        print(f"  MAX |Z_fock - Z_pf(-+++)|  = {max_err_pf:.3e}")
        print(f"  MAX |Z_fock - Z_det(-+++)| = {max_err_det:.3e}")


if __name__ == "__main__":
    main()

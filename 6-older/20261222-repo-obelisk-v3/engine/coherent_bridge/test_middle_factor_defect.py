"""Verification tests for the middle-factor defect reduction and obstructions on 1/2 < g < 1.

Owning note: theory/acquisition/middle-factor-defect-cap.md
Pointer: theory/acquisition/coactivity-overhead-bound.md §5
"""
from __future__ import annotations

import math
import unittest

import numpy as np
from scipy.linalg import solve_continuous_lyapunov


def _solve_middle_factor(H: np.ndarray, e: np.ndarray, f: np.ndarray, g: float) -> dict[str, np.ndarray]:
    n = H.shape[0]
    T = np.outer(e, f.conj()) + np.outer(f, e.conj())
    K = np.eye(n) - g * T
    A = K + 1j * H
    C = solve_continuous_lyapunov(A, 2.0 * np.eye(n))
    C = 0.5 * (C + C.conj().T)
    Z = np.linalg.inv(C)
    Z = 0.5 * (Z + Z.conj().T)
    Cp = solve_continuous_lyapunov(A, T @ C + C @ T)
    Cp = 0.5 * (Cp + Cp.conj().T)
    D = Z + g * (Z @ Cp @ Z) - np.eye(n)
    D = 0.5 * (D + D.conj().T)
    S = (C - np.eye(n)) / (2.0 * g)
    P = solve_continuous_lyapunov(A, S @ K @ S)
    P = 0.5 * (P + P.conj().T)
    return {"A": A, "K": K, "T": T, "C": C, "Z": Z, "D": D, "S": S, "P": P, "Cp": Cp}


def _soft_ancilla(g: float, h: float) -> dict[str, np.ndarray]:
    H = np.array([[0.0, 0.0, h], [0.0, 0.0, 0.0], [h, 0.0, 0.0]], dtype=complex)
    e = np.array([1.0, 1.0, 0.0], dtype=complex) / math.sqrt(2.0)
    f = np.array([1.0, -1.0, 0.0], dtype=complex) / math.sqrt(2.0)
    return _solve_middle_factor(H, e, f, g)


class MiddleFactorDefectTests(unittest.TestCase):
    def test_stronger_unit_spin_comparison_fails(self) -> None:
        """A nonnegative polynomial in D detects a failing D-eigenvector exactly."""
        try:
            import sympy as sp
        except ImportError:
            self.skipTest("SymPy required for the exact Lyapunov certificate")

        I = sp.eye(3)
        T = sp.diag(1, -1, 0)
        g = sp.Rational(4, 7)
        a, b = sp.Rational(5, 3), sp.Rational(1, 5)
        drift = I - g*T + sp.Matrix([[0, a, -b], [-a, 0, 1], [b, -1, 0]])
        lyapunov = sp.kronecker_product(drift, I) + sp.kronecker_product(I, drift)
        inverse = lyapunov.inv()
        C = (inverse * (2*I).reshape(9, 1)).reshape(3, 3)
        Cp = (inverse * (T*C + C*T).reshape(9, 1)).reshape(3, 3)
        self.assertEqual(drift*C + C*drift.T, 2*I)
        self.assertEqual(drift*Cp + Cp*drift.T, T*C + C*T)
        Z = C.inv()
        D = Z*(C + g*Cp)*Z - I
        W = 2*(Z-I)/g + T
        weight = ((I + 74*D)*(I - 60*D))**2
        average = sp.trace(weight*(I + W**2 + W - T**2)) / sp.trace(weight)
        self.assertEqual(average, sp.Rational(
            -1109673872993760513354185516471431786210209599,
            2981257553607375014927056463338129270614589387201,
        ))
        self.assertLess(average, -sp.Rational(1, 3000))
        defect_squared_trace = sp.trace(D**2)
        self.assertEqual(defect_squared_trace, sp.Rational(
            1547763475906390060800, 3275473665505602586264801,
        ))
        self.assertLess(defect_squared_trace, (g/4)**2)

    def test_exact_defect_and_derivative_identities(self) -> None:
        rng = np.random.default_rng(20261124)
        for n in (3, 4, 5):
            for g in (0.25, 0.6, 0.85):
                M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
                H = 0.5 * (M + M.conj().T)
                Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
                res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
                A, T, C, Z, D, S, P, Cp = (
                    res["A"], res["T"], res["C"], res["Z"], res["D"], res["S"], res["P"], res["Cp"]
                )
                # L(S) = T
                self.assertLess(float(np.linalg.norm(A @ S + S @ A.conj().T - T)), 1e-12)
                # d_g S = S^2 + 2 P
                dS = (g * Cp - (C - np.eye(n))) / (2.0 * g * g)
                self.assertLess(float(np.linalg.norm(dS - (S @ S + 2.0 * P))), 1e-12)
                # C D C = 4 g^2 (P - S^2/2)
                self.assertLess(
                    float(np.linalg.norm(C @ D @ C - 4.0 * g * g * (P - 0.5 * (S @ S)))),
                    1e-12,
                )
                # D = 4 g^2 Z P Z - 1/2 (Z - I)^2
                D_id = 4.0 * g * g * (Z @ P @ Z) - 0.5 * ((Z - np.eye(n)) @ (Z - np.eye(n)))
                self.assertLess(float(np.linalg.norm(D - D_id)), 1e-12)
                # Immediate lower bound lambda_min(D) >= -g^2 / 2 and spec(Z) subset [1-g, 1+g]
                eigs_Z = np.linalg.eigvalsh(Z)
                self.assertGreaterEqual(float(eigs_Z[0]), 1.0 - g - 1e-12)
                self.assertLessEqual(float(eigs_Z[-1]), 1.0 + g + 1e-12)
                self.assertGreaterEqual(float(np.linalg.eigvalsh(D)[0]), -0.5 * g * g - 1e-12)

    def test_pure_port_defect_vanishes(self) -> None:
        rng = np.random.default_rng(7)
        e = np.array([1.0, 0.0], dtype=complex)
        f = np.array([0.0, 1.0], dtype=complex)
        for g in (0.15, 0.55, 0.92):
            M = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
            H = 0.5 * (M + M.conj().T)
            res = _solve_middle_factor(H, e, f, g)
            B = (res["Z"] - np.eye(2)) / g
            self.assertLess(float(np.linalg.norm(res["D"])), 1e-12)
            self.assertLess(float(np.linalg.norm((2.0 * B + res["T"]) @ (2.0 * B + res["T"]) - np.eye(2))), 1e-12)

    def test_loewner_sandwich_and_eigenvector_quadratic_equivalence(self) -> None:
        rng = np.random.default_rng(19)
        M = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
        H = 0.5 * (M + M.conj().T)
        Q, _ = np.linalg.qr(rng.normal(size=(4, 2)) + 1j * rng.normal(size=(4, 2)))
        g = 0.75
        res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
        C, Z, D, T, S, P = res["C"], res["Z"], res["D"], res["T"], res["S"], res["P"]
        # Loewner sandwich holds on this instance since ||D||_op <= g/4
        self.assertLessEqual(float(np.linalg.norm(D, ord=2)), g / 4.0 + 1e-12)
        upper_slack = 0.5 * (S @ S) + (C @ C) / (16.0 * g) - P
        lower_slack = P - (0.5 * (S @ S) - (C @ C) / (16.0 * g))
        self.assertGreaterEqual(float(np.linalg.eigvalsh(upper_slack)[0]), -1e-12)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(lower_slack)[0]), -1e-12)

        # On unit eigenvectors of D: ||Op v||^2 lies in [(1 - g/4) Delta + g^2/4 pi, (1 + g/4) Delta + g^2/4 pi]
        Op = Z + 0.5 * g * T
        Pi = T @ T
        eigs_D, vecs_D = np.linalg.eigh(D)
        for k in range(4):
            v = vecs_D[:, k]
            norm_sq = float(np.real(np.vdot(Op @ v, Op @ v)))
            delta = 2.0 * float(np.real(np.vdot(v, Op @ v))) - 1.0
            pi_val = float(np.real(np.vdot(v, Pi @ v)))
            # Exact identity: 2 * lam * (delta / 2) = norm_sq - delta - (g^2 / 4) * pi_val
            # wait: check exact sign: ||Op v||^2 - (1 + lam) * delta - (g^2 / 4) * pi_val == 0
            lam = float(eigs_D[k])
            self.assertAlmostEqual(norm_sq, (1.0 + lam) * delta + 0.25 * g * g * pi_val, places=11)
            self.assertLessEqual(norm_sq, (1.0 + g / 4.0) * delta + 0.25 * g * g * pi_val + 1e-11)
            self.assertGreaterEqual(norm_sq, (1.0 - g / 4.0) * delta + 0.25 * g * g * pi_val - 1e-11)

    def test_soft_ancilla_sharpness_and_forward_lyapunov_obstruction(self) -> None:
        g, h = 0.8, 0.6  # h = (2 - g)/2
        res = _soft_ancilla(g, h)
        A, C, D, S, P = res["A"], res["C"], res["D"], res["S"], res["P"]
        ev_D = np.linalg.eigvalsh(D)
        expected = g * g / (4.0 * (2.0 - g))
        self.assertAlmostEqual(float(ev_D[-1]), expected, places=12)
        self.assertAlmostEqual(float(ev_D[0]), -expected, places=12)
        self.assertLess(expected, g / 4.0)

        # Slack is strictly PSD, yet its forward Lyapunov image has a negative eigenvalue (~ -0.1643, scaled -0.4206)
        slack = 0.5 * (S @ S) + (C @ C) / (16.0 * g) - P
        L_slack = A @ slack + slack @ A.conj().T
        L_slack = 0.5 * (L_slack + L_slack.conj().T)
        self.assertGreater(float(np.linalg.eigvalsh(slack)[0]), 0.02)
        self.assertLess(float(np.linalg.eigvalsh(L_slack)[0]), -0.15)
        self.assertLess(4.0 * g * g * float(np.linalg.eigvalsh(L_slack)[0]), -0.40)

    def test_left_eigenvector_directions_miss_optimal_ancilla_as_g_to_1(self) -> None:
        overlaps = []
        for g in (0.9, 0.99, 0.999):
            res = _soft_ancilla(g, (2.0 - g) / 2.0)
            A, C, D = res["A"], res["C"], res["D"]
            _, W = np.linalg.eig(A.conj().T)
            CW = C @ W
            CW = CW / np.linalg.norm(CW, axis=0, keepdims=True)
            _, vecs_D = np.linalg.eigh(D)
            # Top eigenvector of D (index 2) becomes orthogonal to every C w_left
            ov = max(abs(np.vdot(vecs_D[:, 2], CW[:, j])) for j in range(3))
            overlaps.append(ov)
        self.assertGreater(overlaps[0], overlaps[1])
        self.assertGreater(overlaps[1], overlaps[2])
        self.assertLess(overlaps[2], 0.04)

    def test_directional_quarter_cap_on_left_eigenvectors(self) -> None:
        rng = np.random.default_rng(101)
        for g in (0.55, 0.8, 0.95):
            M = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
            H = 0.5 * (M + M.conj().T)
            Q, _ = np.linalg.qr(rng.normal(size=(4, 2)) + 1j * rng.normal(size=(4, 2)))
            res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
            A, C, D = res["A"], res["C"], res["D"]
            _, W = np.linalg.eig(A.conj().T)
            for j in range(4):
                cw = C @ W[:, j]
                rq = abs(float(np.real(np.vdot(cw, D @ cw) / np.vdot(cw, cw))))
                self.assertLessEqual(rq, g / 4.0 + 1e-11)

    def test_universal_state_independent_lower_bound(self) -> None:
        """Theorem: lambda_min(D) >= -c(g) = -(1 - sqrt(1 - g^2))/2 for all g in (0, 1)."""
        rng = np.random.default_rng(2026)
        for g in (0.2, 0.5, 0.8, 0.866, 0.95):
            c_g = 0.5 * (1.0 - math.sqrt(1.0 - g * g))
            # Test that -c(g) >= -g/4 for g <= 4/5
            if g <= 0.8:
                self.assertGreaterEqual(-c_g, -g / 4.0 - 1e-12)
            # Test that -c(g) >= -1/4 for g <= sqrt(3)/2
            if g <= math.sqrt(3.0) / 2.0:
                self.assertGreaterEqual(-c_g, -0.25 - 1e-12)

            for n in (3, 5):
                M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
                H = 0.5 * (M + M.conj().T)
                Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
                res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
                D, Z, T = res["D"], res["Z"], res["T"]
                ev_D = np.linalg.eigvalsh(D)
                # Universal lower bound holds on every instance
                self.assertGreaterEqual(float(ev_D[0]), -c_g - 1e-12)

                # Test state-independent square on random unit vectors
                Op = Z + 0.5 * g * T
                Q_c = Op - (1.0 - c_g) * np.eye(n)
                Pi = T @ T
                for _ in range(5):
                    v = rng.normal(size=n) + 1j * rng.normal(size=n)
                    v = v / np.linalg.norm(v)
                    pi_val = float(np.real(np.vdot(v, Pi @ v)))
                    q_norm_sq = float(np.real(np.vdot(Q_c @ v, Q_c @ v)))
                    # E_c(v) = ||Q_c v||^2 + (g^2/4)(1 - pi) >= 0
                    E_c = q_norm_sq + 0.25 * g * g * (1.0 - pi_val)
                    self.assertGreaterEqual(E_c, -1e-12)

    def test_eigenvector_commutator_and_zero_variance_ray(self) -> None:
        """Verify the exact eigenvector identity and commutator collapse."""
        rng = np.random.default_rng(42)
        n, g = 4, 0.82
        M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        H = 0.5 * (M + M.conj().T)
        Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
        res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
        D, Z, T = res["D"], res["Z"], res["T"]
        L = Z - np.eye(n)
        Op = Z + 0.5 * g * T
        Pi = T @ T

        eigs_D, vecs_D = np.linalg.eigh(D)
        for k in range(n):
            v = vecs_D[:, k]
            lam = float(eigs_D[k])
            delta = 2.0 * float(np.real(np.vdot(v, Op @ v))) - 1.0

            # 1. Exact identity: lam * delta = ||L v||^2 + g Re<L v, T v>
            lv = L @ v
            tv = T @ v
            rhs = float(np.real(np.vdot(lv, lv))) + g * float(np.real(np.vdot(lv, tv)))
            self.assertAlmostEqual(lam * delta, rhs, places=11)

            # 2. Commutator collapse: (ell + g <T>) + lam * delta = -Im <L_perp v, H_perp v>
            ell = float(np.real(np.vdot(v, lv)))
            t_exp = float(np.real(np.vdot(v, tv)))
            l_perp = lv - ell * v
            hv = H @ v
            h_exp = float(np.real(np.vdot(v, hv)))
            h_perp = hv - h_exp * v
            commutator_term = -float(np.imag(np.vdot(l_perp, h_perp)))
            self.assertAlmostEqual((ell + g * t_exp) + lam * delta, commutator_term, places=11)

        # Zero-variance port ray exact intersection points
        g_quarter = 6.0 - 3.0 * math.sqrt(3.0)  # ~ 0.803848
        g_gfree = (5.0 * math.sqrt(2.0) - 1.0) / 7.0  # ~ 0.867295
        self.assertAlmostEqual(g_quarter, 0.803847577, places=6)
        self.assertAlmostEqual(g_gfree, 0.867295402, places=6)

    def test_2x2_transfer_function_kernel_reduction(self) -> None:
        """Verify the exact 2x2 transfer-function kernels and resolvent identities."""
        rng = np.random.default_rng(7)
        n, g = 6, 0.8
        M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        H = 0.5 * (M + M.conj().T)
        U = np.eye(n, dtype=complex)
        U[:2, :2] = np.array([[1.0, 1.0], [1.0, -1.0]]) / math.sqrt(2.0)
        H_b = U.conj().T @ H @ U
        H0, B, Hd = H_b[:2, :2], H_b[:2, 2:], H_b[2:, 2:]
        K0 = np.diag([1.0 - g, 1.0 + g])
        K_b = np.diag([1.0 - g, 1.0 + g] + [1.0] * (n - 2))
        A_b = K_b + 1j * H_b

        def transfer_objects(w: float):
            Rd = np.linalg.inv(np.eye(n - 2) + 1j * (Hd + w * np.eye(n - 2)))
            Sig = B @ Rd @ B.conj().T
            Reff = np.linalg.inv(K0 + 1j * (H0 + w * np.eye(2)) + Sig)
            V = np.vstack([Reff, -1j * Rd @ B.conj().T @ Reff])
            return V, Sig, Reff

        w1, w2 = 0.7, -1.3
        V1, Sig1, Reff1 = transfer_objects(w1)
        V2, Sig2, Reff2 = transfer_objects(w2)
        R1 = np.linalg.inv(A_b + 1j * w1 * np.eye(n))

        # Identity G_I
        err_I = float(
            np.linalg.norm(
                V1.conj().T @ V2
                - Reff1.conj().T @ (np.eye(2) + (Sig1.conj().T + Sig2) / (2.0 + 1j * (w2 - w1))) @ Reff2
            )
        )
        # Identity G_K
        err_K = float(
            np.linalg.norm(
                V1.conj().T @ K_b @ V2
                - Reff1.conj().T @ (K0 + (Sig1.conj().T + Sig2) / (2.0 + 1j * (w2 - w1))) @ Reff2
            )
        )
        # Full resolvent identity
        err_R = float(np.linalg.norm(R1 @ V2 - (V1 - V2) / (1j * (w2 - w1))))
        self.assertLess(err_I, 1e-12)
        self.assertLess(err_K, 1e-12)
        self.assertLess(err_R, 1e-12)

    def test_single_qubit_spin_invariants_and_pauli_mass(self) -> None:
        """Theorem: Tr(Z) = n, Tr(W) = 0, and Tr(W^2) = 2 in every dimension n for every H and g."""
        rng = np.random.default_rng(20261125)
        for n in (3, 4, 5, 6):
            for g in (0.2, 0.51, 0.75, 0.92):
                M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
                H = 0.5 * (M + M.conj().T)
                Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
                res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
                Z, T = res["Z"], res["T"]
                L = Z - np.eye(n)
                W = (2.0 / g) * L + T

                # 1. Diagonal lemma in Z-eigenbasis: <phi_j, T phi_j> = (1 - zeta_j)/g
                eigs_Z, vecs_Z = np.linalg.eigh(Z)
                for j in range(n):
                    phi = vecs_Z[:, j]
                    t_diag = float(np.real(np.vdot(phi, T @ phi)))
                    expected_t = (1.0 - float(eigs_Z[j])) / g
                    self.assertAlmostEqual(t_diag, expected_t, places=11)

                # 2. Universal traces: Tr(Z) = n, Tr(L) = 0, Tr(W) = 0
                self.assertAlmostEqual(float(np.trace(Z).real), float(n), places=11)
                self.assertAlmostEqual(float(np.trace(L).real), 0.0, places=11)
                self.assertAlmostEqual(float(np.trace(W).real), 0.0, places=11)

                # 3. Exact Pauli mean-square: Tr(W^2) = 2 identically
                w_sq = W @ W
                self.assertAlmostEqual(float(np.trace(w_sq).real), 2.0, places=11)

                # 4. Operator norm bound: ||W||_op < sqrt(2)
                self.assertLess(float(np.linalg.norm(W, ord=2)), math.sqrt(2.0))

    def test_exact_eigenvector_spin_rayleigh_quotient(self) -> None:
        """Check the Rayleigh identity and both extremal directions of the soft ancilla."""
        rng = np.random.default_rng(888)
        for n in (3, 4, 5):
            for g in (0.51, 0.70, 0.85):
                M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
                H = 0.5 * (M + M.conj().T)
                Q, _ = np.linalg.qr(rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2)))
                res = _solve_middle_factor(H, Q[:, 0], Q[:, 1], g)
                D, Z, T = res["D"], res["Z"], res["T"]
                L = Z - np.eye(n)
                W = (2.0 / g) * L + T
                Pi = T @ T

                eigs_D, vecs_D = np.linalg.eigh(D)
                for k in range(n):
                    v = vecs_D[:, k]
                    lam = float(eigs_D[k])
                    w_exp = float(np.real(np.vdot(v, W @ v)))
                    w2_exp = float(np.real(np.vdot(v, (W @ W) @ v)))
                    pi_exp = float(np.real(np.vdot(v, Pi @ v)))

                    delta = 1.0 + g * w_exp
                    self.assertGreater(delta, 0.0)

                    # Exact identity
                    lhs = lam * delta
                    rhs = 0.25 * g * g * (w2_exp - pi_exp)
                    self.assertAlmostEqual(lhs, rhs, places=11)

        # Soft ancilla meets +/- 1. That is saturation of the ancilla, not a general bound.
        for g in (0.6, 0.8, 0.95):
            h = (2.0 - g) / 2.0
            res = _soft_ancilla(g, h)
            D, Z, T = res["D"], res["Z"], res["T"]
            W = (2.0 / g) * (Z - np.eye(3)) + T
            Pi = T @ T
            eigs_D, vecs_D = np.linalg.eigh(D)

            # Negative extreme (port-like)
            v_neg = vecs_D[:, 0]
            w_exp = float(np.real(np.vdot(v_neg, W @ v_neg)))
            w2_exp = float(np.real(np.vdot(v_neg, (W @ W) @ v_neg)))
            pi_exp = float(np.real(np.vdot(v_neg, Pi @ v_neg)))
            self.assertAlmostEqual(w_exp, -0.5, places=11)
            self.assertAlmostEqual(w2_exp, 0.5, places=11)
            self.assertAlmostEqual(pi_exp, 1.0, places=11)
            self.assertAlmostEqual(w2_exp + w_exp - pi_exp, -1.0, places=11)

            # Positive extreme (dark-like)
            v_pos = vecs_D[:, 2]
            w_exp_p = float(np.real(np.vdot(v_pos, W @ v_pos)))
            w2_exp_p = float(np.real(np.vdot(v_pos, (W @ W) @ v_pos)))
            pi_exp_p = float(np.real(np.vdot(v_pos, Pi @ v_pos)))
            self.assertAlmostEqual(w_exp_p, -0.5, places=11)
            self.assertAlmostEqual(w2_exp_p, 0.5, places=11)
            self.assertAlmostEqual(pi_exp_p, 0.0, places=11)
            self.assertAlmostEqual(w2_exp_p - w_exp_p - pi_exp_p, 1.0, places=11)

    def test_5d_chiral_family_and_dark_mode_leakage(self) -> None:
        """One numerical 5D family at g = 0.51. Not a bound on every dark perturbation."""
        g = 0.51
        p, r0, rs, q0, qs, qa, alpha = -0.1355, 0.5850, 0.5655, 0.5939, 0.2479, 0.9649, 1.1856
        H = np.array(
            [
                [0, 1j * p, r0, rs, 0],
                [-1j * p, 0, q0, qs, 1j * qa],
                [r0, q0, 0, 0, 0],
                [rs, qs, 0, 0, alpha],
                [0, -1j * qa, 0, alpha, 0],
            ],
            dtype=complex,
        )
        e = np.array([1, 1, 0, 0, 0], dtype=complex) / math.sqrt(2.0)
        f = np.array([1, -1, 0, 0, 0], dtype=complex) / math.sqrt(2.0)

        res = _solve_middle_factor(H, e, f, g)
        D = res["D"]
        norm_D = float(np.linalg.norm(D, ord=2))
        self.assertAlmostEqual(norm_D, 0.044949, places=5)
        self.assertLess(norm_D, g / 4.0)

        # Port/dark block decomposition
        P_port = np.zeros((5, 5))
        P_port[0, 0] = P_port[1, 1] = 1.0
        P_dark = np.eye(5) - P_port

        D_pp = P_port @ D @ P_port
        D_pd = P_port @ D @ P_dark
        self.assertAlmostEqual(float(np.linalg.norm(D_pp, ord=2)), 0.044028, places=5)
        self.assertAlmostEqual(float(np.linalg.norm(D_pd, ord=2)), 0.020510, places=5)

        # Extreme eigenvector is > 98.5% concentrated in the port block
        eigs_D, vecs_D = np.linalg.eigh(D)
        v_ext = vecs_D[:, 0]
        port_mass = float(np.real(np.vdot(v_ext, P_port @ v_ext)))
        self.assertGreater(port_mass, 0.985)

    def test_high_gauge_ancilla_rigidity(self) -> None:
        """The soft-ancilla value g^2 / (4(2-g)) is below g/4. This does not test other Hamiltonians."""
        for g in (0.70, 0.765, 0.80, 0.85, 0.90, 0.95):
            delta = g * g / (4.0 * (2.0 - g))
            self.assertLess(delta, g / 4.0)
            self.assertLess(delta, 0.25)
            # Ratio g / (2 - g) < 1
            ratio = delta / (g / 4.0)
            self.assertAlmostEqual(ratio, g / (2.0 - g), places=12)
            self.assertLess(ratio, 1.0)


if __name__ == "__main__":
    unittest.main()

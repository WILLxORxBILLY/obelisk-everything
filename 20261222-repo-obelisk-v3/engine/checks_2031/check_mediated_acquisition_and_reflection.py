"""Executable checks for the mediated-acquisition, loop-sign, and reflection/recovery propositions.

Owning notes:
  theory/dynamics/mediated-relations-and-reflection-memory.md  §1.10 (two-site acquisition theorem), §2.11 (recovery)
  theory/dynamics/stationary-identifiability-and-loop-sign.md   §§1, 4-8 (three-site theorem and its limits)

Each test checks a stated identity, bound, or counterexample independently of the note's own arithmetic:
exact rational arithmetic where the claim is algebraic, quadrature for integrals, and Monte Carlo only where the
claim is about a sampling model (and then with a tolerance derived from the sample size). Numerical trials here
are checks, not proofs; the analytic proofs live in the notes, and the purely algebraic steps are also
machine-checked in lean/Mathlib/ObeliskMathlib/MediatedAcquisition.lean.

Run: PYTHONPATH=. python -m unittest engine.checks_2031.check_mediated_acquisition_and_reflection -v
"""
from __future__ import annotations

import itertools
import math
import unittest
from fractions import Fraction as Fr

import numpy as np
from scipy import integrate
from scipy.linalg import expm, solve_continuous_lyapunov


# ---------------------------------------------------------------------------------------------------------------
# Shared helpers
# ---------------------------------------------------------------------------------------------------------------

def sign_mark_table(rho: float) -> np.ndarray:
    """J_ab = P(sgn q1 = a, sgn q2 = b), a, b in (+, -), for a centered bivariate Gaussian with correlation rho."""
    t = 2.0 / math.pi * math.asin(rho)
    return 0.25 * np.array([[1.0 + t, 1.0 - t], [1.0 - t, 1.0 + t]])


def invert_sign_odds(R: float) -> float:
    """rho = sin[(pi/2) tanh(log R / 4)]."""
    return math.sin(0.5 * math.pi * math.tanh(math.log(R) / 4.0))


def corr_from_precision(Q: np.ndarray) -> np.ndarray:
    S = np.linalg.inv(Q)
    d = np.sqrt(np.diag(S))
    return S / np.outer(d, d)


def chi_from_corr(C: np.ndarray) -> int:
    P = np.linalg.inv(C)
    return int(-np.sign(P[0, 1] * P[1, 2] * P[0, 2]))


def exact_ldl(M: list[list[Fr]]) -> tuple[list[list[Fr]], list[Fr]]:
    n = len(M)
    L = [[Fr(0)] * n for _ in range(n)]
    D = [Fr(0)] * n
    for j in range(n):
        D[j] = M[j][j] - sum(L[j][k] ** 2 * D[k] for k in range(j))
        L[j][j] = Fr(1)
        for i in range(j + 1, n):
            L[i][j] = (M[i][j] - sum(L[i][k] * L[j][k] * D[k] for k in range(j))) / D[j]
    return L, D


def to_sl(r: float, h: float) -> tuple[float, float]:
    D = 1.0 - h
    return -math.log(D), math.log(r / D)


def from_sl(s: float, ell: float) -> tuple[float, float]:
    D = math.exp(-s)
    return D * math.exp(ell), 1.0 - D


def phi_rh(r: float, h: float) -> tuple[float, float]:
    return 1.0 - h, 1.0 - r  # canon geometry 5.1: (r, D) -> (D, r)


def tc_rh(c: float, r: float, h: float) -> tuple[float, float]:
    return c * r, 1.0 - c * (1.0 - h)  # canon geometry 4.2


# ---------------------------------------------------------------------------------------------------------------
# Part A: two-site potential -> acquired association -> calibrated response
# ---------------------------------------------------------------------------------------------------------------

class TwoSiteAcquisitionTheorem(unittest.TestCase):
    def test_frozen_z_gibbs_law_and_sign_mark_table(self) -> None:
        """Sigma = beta^-1 Q^-1, rho = c/k0, and J = 1/4[[1+t,1-t],[1-t,1+t]] with eigenvalues 1/2 and t/2."""
        rng = np.random.default_rng(7)
        for _ in range(20):
            k0 = rng.uniform(0.5, 3.0)
            alpha = rng.uniform(-0.95, 0.95) * k0
            z = rng.uniform(-2.0, 2.0)
            beta = rng.uniform(0.2, 5.0)
            c = alpha * math.tanh(z)
            Q = np.array([[k0, -c], [-c, k0]])
            # Gibbs precision is beta * Hessian of E in q at frozen z: differentiate E itself (central differences).
            E = lambda q1, q2: 0.5 * k0 * (q1 ** 2 + q2 ** 2) - alpha * math.tanh(z) * q1 * q2 + (z * z - 1) ** 2 / 4
            q0, hd = rng.normal(size=2), 1e-3
            hess = np.empty((2, 2))
            for i in range(2):
                for j in range(2):
                    ei, ej = np.eye(2)[i] * hd, np.eye(2)[j] * hd
                    hess[i, j] = (E(*(q0 + ei + ej)) - E(*(q0 + ei - ej)) - E(*(q0 - ei + ej)) + E(*(q0 - ei - ej))) / (4 * hd * hd)
            self.assertTrue(np.allclose(hess, Q, atol=1e-6))
            Sigma = np.linalg.inv(beta * Q)
            closed = (1.0 / beta) / (k0 ** 2 - c ** 2) * np.array([[k0, c], [c, k0]])
            self.assertTrue(np.allclose(Sigma, closed, atol=1e-13))
            self.assertTrue(np.allclose(Sigma, np.linalg.inv(Q) / beta, atol=1e-13))
            self.assertAlmostEqual(Sigma[0, 1] / math.sqrt(Sigma[0, 0] * Sigma[1, 1]), c / k0, places=13)
            J = sign_mark_table(c / k0)
            t = 2.0 / math.pi * math.asin(c / k0)
            self.assertTrue(np.allclose(J @ np.array([1.0, 1.0]), 0.5 * np.array([1.0, 1.0])))
            self.assertTrue(np.allclose(J @ np.array([1.0, -1.0]), 0.5 * t * np.array([1.0, -1.0])))
        # Sign marks from exact Gaussian draws reproduce J (Monte Carlo; tolerance ~ 6 standard errors)
        k0, c, beta, N = 2.0, -0.9, 1.7, 400_000
        Q = np.array([[k0, -c], [-c, k0]])
        q = rng.multivariate_normal(np.zeros(2), np.linalg.inv(Q) / beta, size=N)
        s1, s2 = q[:, 0] > 0, q[:, 1] > 0
        J_emp = np.array([[np.mean(s1 & s2), np.mean(s1 & ~s2)], [np.mean(~s1 & s2), np.mean(~s1 & ~s2)]])
        self.assertLess(float(np.max(np.abs(J_emp - sign_mark_table(c / k0)))), 6.0 * 0.5 / math.sqrt(N))

    def test_pooled_symmetric_invariant_recovers_c_over_k0_and_gains_cancel(self) -> None:
        """K_acq = lambda D J D; R = K++ K-- / K+-^2 gives c/k0 = sin[(pi/2) tanh(log R / 4)] for every gain."""
        rng = np.random.default_rng(11)
        for _ in range(50):
            k0 = rng.uniform(0.5, 3.0)
            c = rng.uniform(-0.99, 0.99) * k0
            lam = rng.uniform(0.1, 1e4)
            eta = rng.uniform(0.01, 1.0, size=2)
            K = lam * np.diag(eta) @ sign_mark_table(c / k0) @ np.diag(eta)
            self.assertAlmostEqual(K[0, 1], K[1, 0], places=10)
            R = K[0, 0] * K[1, 1] / K[0, 1] ** 2
            self.assertAlmostEqual(invert_sign_odds(R), c / k0, places=11)
            t = 2.0 / math.pi * math.asin(c / k0)
            self.assertAlmostEqual(math.log(R), 4.0 * math.atanh(t), places=10)

    def test_paired_poisson_emission_with_factorized_detection_gives_K_acq(self) -> None:
        """Declared source + detector model: Poisson pair events with Gibbs marks, independent per-mark detection
        with category gains eta_a. Detected coincidence counts then have mean lambda T eta_a eta_b J_ab."""
        rng = np.random.default_rng(5)
        k0, c, beta = 2.0, 1.1, 0.8
        eta = np.array([0.7, 0.35])
        Lam = 600_000.0  # lambda * T
        n_events = rng.poisson(Lam)
        q = rng.multivariate_normal(np.zeros(2), np.linalg.inv(np.array([[k0, -c], [-c, k0]])) / beta, size=n_events)
        m1 = (q[:, 0] <= 0).astype(int)  # 0 = '+', 1 = '-'
        m2 = (q[:, 1] <= 0).astype(int)
        det1 = rng.random(n_events) < eta[m1]
        det2 = rng.random(n_events) < eta[m2]
        both = det1 & det2
        K_hat = np.zeros((2, 2))
        np.add.at(K_hat, (m1[both], m2[both]), 1.0)
        K_mean = Lam * np.diag(eta) @ sign_mark_table(c / k0) @ np.diag(eta)
        self.assertLess(float(np.max(np.abs(K_hat - K_mean) / np.sqrt(K_mean))), 6.0)
        rho_hat = invert_sign_odds(K_hat[0, 0] * K_hat[1, 1] / (0.5 * (K_hat[0, 1] + K_hat[1, 0])) ** 2)
        self.assertLess(abs(rho_hat - c / k0), 0.01)

    def test_nondestructive_read_does_not_freeze_memory(self) -> None:
        """E[q1 q2 | z] = beta^-1 c/(k0^2 - c^2): the mean write force alpha sech^2(z) E[q1 q2|z] is nonzero."""
        rng = np.random.default_rng(3)
        k0, alpha, beta = 2.0, 1.0, 2.0
        for z in (-1.0, -0.3, 0.6, 1.0):
            c = alpha * math.tanh(z)
            cov12 = (1.0 / beta) * c / (k0 ** 2 - c ** 2)
            q = rng.multivariate_normal(np.zeros(2), np.linalg.inv(np.array([[k0, -c], [-c, k0]])) / beta, size=300_000)
            self.assertAlmostEqual(float(np.mean(q[:, 0] * q[:, 1])), cov12, delta=0.006)
            write_force = alpha / math.cosh(z) ** 2 * cov12
            self.assertGreater(abs(write_force), 0.0)
            self.assertEqual(np.sign(write_force), np.sign(z))
        # Consequence: z = +-1 are no longer zeros of the mean drift U'(z) balance; the stored state moves.
        mean_drift = lambda z: z - z ** 3 + alpha / math.cosh(z) ** 2 * (1.0 / beta) * (
            alpha * math.tanh(z)) / (k0 ** 2 - (alpha * math.tanh(z)) ** 2)
        self.assertGreater(abs(mean_drift(1.0)), 1e-3)
        self.assertGreater(abs(mean_drift(-1.0)), 1e-3)

    def test_five_settings_reconstruct_a_and_symmetric_K_and_blank_removes_offset(self) -> None:
        """v(g) = -a.g + g.K g, v(0) = 0: five distinct settings give (a1, a2, K11, K22, K12); offset needs a blank."""
        def v(g, a, K, v0=Fr(0)):
            return v0 - (a[0] * g[0] + a[1] * g[1]) + (
                g[0] * (K[0][0] * g[0] + K[0][1] * g[1]) + g[1] * (K[1][0] * g[0] + K[1][1] * g[1]))

        def reconstruct(vals, h):
            v1, v1h, v2, v2h, v12 = vals
            K11 = 2 * (v1 - 2 * v1h) / h ** 2
            K22 = 2 * (v2 - 2 * v2h) / h ** 2
            a1 = (v1 - 4 * v1h) / h
            a2 = (v2 - 4 * v2h) / h
            K12 = (v12 - v1 - v2) / (2 * h ** 2)
            return a1, a2, K11, K22, K12

        rng = np.random.default_rng(1)
        for _ in range(25):
            a = [Fr(int(x), 7) for x in rng.integers(-20, 20, size=2)]
            k = [Fr(int(x), 11) for x in rng.integers(-20, 20, size=3)]
            K = [[k[0], k[2]], [k[2], k[1]]]
            h = Fr(int(rng.integers(1, 9)), 5)
            settings = [(h, 0), (h / 2, 0), (0, h), (0, h / 2), (h, h)]
            got = reconstruct([v(g, a, K) for g in settings], h)
            self.assertEqual(got, (a[0], a[1], K[0][0], K[1][1], K[0][1]))
            # An unknown constant offset biases the five-setting answer ...
            v0 = Fr(3, 13)
            biased = reconstruct([v(g, a, K, v0) for g in settings], h)
            self.assertNotEqual(biased, got)
            # ... and a blank (g = 0) measurement under the same source law removes it exactly.
            blank = v((0, 0), a, K, v0)
            fixed = reconstruct([v(g, a, K, v0) - blank for g in settings], h)
            self.assertEqual(fixed, got)

    def test_paired_poisson_void_functional_is_exactly_quadratic(self) -> None:
        """One readout that has the five-setting form: log P(no detection) with mark-wise pass probability g_a.
        For Poisson pairs with marks ~ J and gains eta: v(g) = Lam sum_ab J_ab[(1-eta_a g_a)(1-eta_b g_b) - 1]
        = -a.g + g.(Lam D J D) g with a = Lam eta (row sums of J are 1/2)."""
        Lam = 2.5
        eta = np.array([0.8, 0.45])
        J = sign_mark_table(-0.4)
        def v_exact(g):
            return Lam * sum(J[i, j] * ((1 - eta[i] * g[i]) * (1 - eta[j] * g[j]) - 1) for i in range(2) for j in range(2))
        K = Lam * np.diag(eta) @ J @ np.diag(eta)
        a = Lam * eta
        rng = np.random.default_rng(2)
        for _ in range(30):
            g = rng.uniform(0.0, 1.0, size=2)
            self.assertAlmostEqual(v_exact(g), -a @ g + g @ K @ g, places=13)
        # Monte Carlo of the void probability at one setting (each setting is its own experiment).
        g = np.array([0.9, 0.6])
        trials, voids = 200_000, 0
        n = rng.poisson(Lam, size=trials)
        tot = int(n.sum())
        idx = rng.choice(4, size=tot, p=J.reshape(-1))
        a_m, b_m = idx // 2, idx % 2
        detected = (rng.random(tot) < eta[a_m] * g[a_m]) | (rng.random(tot) < eta[b_m] * g[b_m])
        owner = np.repeat(np.arange(trials), n)
        any_det = np.zeros(trials, dtype=bool)
        np.logical_or.at(any_det, owner, detected)
        voids = int(np.sum(~any_det))
        p = math.exp(v_exact(g))
        self.assertLess(abs(voids / trials - p), 6.0 * math.sqrt(p * (1 - p) / trials))

    def test_endpoint_specific_detectors_need_the_nonsymmetric_invariant(self) -> None:
        """K12 = lambda D1 J D2 is nonsymmetric; R = K++K--/(K+-K-+) is gain-free; the pooled ratio is not."""
        J = [[Fr(1, 4)] * 2 for _ in range(2)]  # zero true coupling
        D1, D2 = (Fr(1), Fr(1, 2)), (Fr(1, 2), Fr(1))
        K = [[D1[i] * J[i][j] * D2[j] for j in range(2)] for i in range(2)]
        self.assertEqual((K[0][0], K[1][1]), (Fr(1, 8), Fr(1, 8)))
        self.assertEqual((K[0][1], K[1][0]), (Fr(1, 4), Fr(1, 16)))
        self.assertEqual(K[0][0] * K[1][1] / (K[0][1] * K[1][0]), Fr(1))
        pooled_cross = (K[0][1] + K[1][0]) / 2
        self.assertEqual(pooled_cross, Fr(5, 32))
        self.assertEqual(K[0][0] * K[1][1] / pooled_cross ** 2, Fr(16, 25))
        self.assertLess(invert_sign_odds(16 / 25), -0.08)  # spurious negative coupling from zero true coupling
        # General gains and couplings: nonsymmetric invariant is exact, squared-denominator is biased by AM-GM.
        rng = np.random.default_rng(9)
        for _ in range(40):
            rho = rng.uniform(-0.95, 0.95)
            Jm = sign_mark_table(rho)
            d1, d2 = rng.uniform(0.05, 1.0, 2), rng.uniform(0.05, 1.0, 2)
            Km = np.diag(d1) @ Jm @ np.diag(d2)
            R = Km[0, 0] * Km[1, 1] / (Km[0, 1] * Km[1, 0])
            self.assertAlmostEqual(invert_sign_odds(R), rho, places=11)
            R_pool = Km[0, 0] * Km[1, 1] / (0.5 * (Km[0, 1] + Km[1, 0])) ** 2
            self.assertLessEqual(R_pool, R * (1 + 1e-12))
        # A quadratic form in a pooled setting g sees only the symmetric part of K12, so five pooled settings
        # cannot recover K+- K-+ : two matrices with equal symmetric parts give identical v at every g.
        Ka = np.array([[0.125, 0.25], [0.0625, 0.125]])
        Kb = Ka + np.array([[0.0, 0.05], [-0.05, 0.0]])
        for g in rng.uniform(0, 1, size=(20, 2)):
            self.assertAlmostEqual(g @ Ka @ g, g @ Kb @ g, places=14)
        self.assertNotAlmostEqual(Ka[0, 1] * Ka[1, 0], Kb[0, 1] * Kb[1, 0], places=6)

    def test_acquired_association_is_entrywise_positive_and_can_be_indefinite(self) -> None:
        """Negative coupling: t < 0, so J (and every D J D) is entrywise positive with one negative eigenvalue."""
        for c_over_k0 in (-0.9, -0.3, -0.01):
            J = sign_mark_table(c_over_k0)
            eta = np.array([0.6, 0.2])
            K = 3.0 * np.diag(eta) @ J @ np.diag(eta)
            self.assertTrue(np.all(K > 0))
            ev = np.linalg.eigvalsh(K)
            self.assertLess(ev[0], 0.0)
            self.assertGreater(ev[1], 0.0)
        self.assertTrue(np.all(np.linalg.eigvalsh(3.0 * np.diag([0.6, 0.2]) @ sign_mark_table(0.4) @ np.diag([0.6, 0.2])) > 0))

    def test_calibrated_response_needs_k0_and_mobility(self) -> None:
        """R fixes only c/k0. Scaling (k0, c) together leaves R unchanged but changes the static response
        (Q^-1)_12 = c/(k0^2 - c^2); fixing (k0, c) but changing mobility mu changes the transient e^{-mu Q t}."""
        ratio = -0.35
        Rs, statics = [], []
        for k0 in (0.5, 1.0, 4.0):
            c = ratio * k0
            Rs.append(((1 + 2 / math.pi * math.asin(ratio)) / (1 - 2 / math.pi * math.asin(ratio))) ** 2)
            statics.append(c / (k0 ** 2 - c ** 2))
        self.assertTrue(all(abs(r - Rs[0]) < 1e-14 for r in Rs))
        self.assertGreater(max(statics) - min(statics), 0.5)
        Q = np.array([[2.0, 0.7], [0.7, 2.0]])
        t = 0.4
        self.assertGreater(abs(expm(-1.0 * Q * t)[0, 1] - expm(-3.0 * Q * t)[0, 1]), 0.02)


# ---------------------------------------------------------------------------------------------------------------
# Part B: three-site sign-odds -> correlation -> precision, and its identifiability limits
# ---------------------------------------------------------------------------------------------------------------

class ThreeSiteTheoremAndLimits(unittest.TestCase):
    def test_sign_odds_to_partial_correlations_with_unequal_stiffness(self) -> None:
        """Common frozen Gaussian law: -P_ij/sqrt(P_ii P_jj) = c_ij/sqrt(k_i k_j); chi = -sgn(P12 P23 P31)."""
        rng = np.random.default_rng(13)
        done = 0
        while done < 40:
            k = rng.uniform(0.8, 3.0, size=3)
            cc = rng.uniform(-0.8, 0.8, size=3)  # c12, c13, c23
            Q = np.diag(k)
            Q[0, 1] = Q[1, 0] = -cc[0]
            Q[0, 2] = Q[2, 0] = -cc[1]
            Q[1, 2] = Q[2, 1] = -cc[2]
            if np.linalg.eigvalsh(Q).min() <= 0.05:
                continue
            C = corr_from_precision(Q)
            C_rec = np.eye(3)
            for i, j in ((0, 1), (0, 2), (1, 2)):
                J = sign_mark_table(C[i, j])
                R = J[0, 0] * J[1, 1] / (J[0, 1] * J[1, 0])
                C_rec[i, j] = C_rec[j, i] = invert_sign_odds(R)
            self.assertTrue(np.allclose(C_rec, C, atol=1e-12))
            P = np.linalg.inv(C_rec)
            pc = -P / np.sqrt(np.outer(np.diag(P), np.diag(P)))
            self.assertAlmostEqual(pc[0, 1], cc[0] / math.sqrt(k[0] * k[1]), places=10)
            self.assertAlmostEqual(pc[0, 2], cc[1] / math.sqrt(k[0] * k[2]), places=10)
            self.assertAlmostEqual(pc[1, 2], cc[2] / math.sqrt(k[1] * k[2]), places=10)
            self.assertEqual(chi_from_corr(C_rec), int(np.sign(cc[0] * cc[1] * cc[2])))
            done += 1

    def test_local_sign_reference_flip_changes_edges_but_not_chi(self) -> None:
        """Flipping site i's sign reference inverts R on its two edges (rho -> -rho); the loop product is invariant."""
        Q = np.array([[2.5, 0.02, -0.7], [0.02, 2.5, -0.7], [-0.7, -0.7, 2.5]])
        C = corr_from_precision(Q)
        base = chi_from_corr(C)
        self.assertEqual(base, -1)
        for flips in itertools.product((1, -1), repeat=3):
            G = np.diag(flips)
            Cf = G @ C @ G
            self.assertEqual(chi_from_corr(Cf), base)
            for i, j in ((0, 1), (0, 2), (1, 2)):
                J = sign_mark_table(Cf[i, j])
                R = J[0, 0] * J[1, 1] / (J[0, 1] * J[1, 0])
                J0 = sign_mark_table(C[i, j])
                R0 = J0[0, 0] * J0[1, 1] / (J0[0, 1] * J0[1, 0])
                self.assertAlmostEqual(math.log(R), flips[i] * flips[j] * math.log(R0), places=12)

    def test_perturbation_lemma_constants_are_analytic_and_sharp(self) -> None:
        """|d rho/d log R| <= pi/8 with equality at log R = 0; ||E||_2 <= (n-1) max|E_ij| (equality for E = eta(11^T - I)),
        so delta = pi eps/4 at n = 3; ||P_hat - P|| <= delta/(m(m - delta)) holds on admissible perturbations and is
        attained only outside that class."""
        def slope(L):
            u = math.tanh(L / 4.0)
            return math.cos(0.5 * math.pi * u) * 0.5 * math.pi * 0.25 * (1.0 - u * u)
        self.assertAlmostEqual(slope(0.0), math.pi / 8.0, places=15)
        grid = np.linspace(-60, 60, 120_001)
        self.assertLessEqual(max(abs(slope(L)) for L in grid), math.pi / 8.0 + 1e-15)
        eta = 1e-3
        E = eta * (np.ones((3, 3)) - np.eye(3))
        self.assertAlmostEqual(float(np.linalg.norm(E, 2)), 2 * eta, places=15)
        eps = 1e-3
        self.assertAlmostEqual(2 * (math.pi / 8.0) * eps, math.pi * eps / 4.0, places=16)
        # (iii) over the admissible class: zero-diagonal perturbations at the log-odds sign vertices.
        Q = np.array([[2.5, 0.02, -0.7], [0.02, 2.5, -0.7], [-0.7, -0.7, 2.5]])
        C = corr_from_precision(Q)
        m = float(np.linalg.eigvalsh(C)[0])
        eps = 0.4
        delta = math.pi * eps / 4.0
        self.assertLess(delta, m)
        L0 = {(i, j): 4.0 * math.atanh(2.0 / math.pi * math.asin(C[i, j])) for i, j in ((0, 1), (0, 2), (1, 2))}
        worst = 0.0
        for signs in itertools.product((1, -1), repeat=3):
            Ch = np.eye(3)
            for s_, (i, j) in zip(signs, L0):
                Ch[i, j] = Ch[j, i] = math.sin(0.5 * math.pi * math.tanh((L0[(i, j)] + s_ * eps) / 4.0))
            self.assertLessEqual(float(np.linalg.norm(Ch - C, 2)), delta + 1e-12)
            worst = max(worst, float(np.linalg.norm(np.linalg.inv(Ch) - np.linalg.inv(C), 2)))
        self.assertLessEqual(worst, delta / (m * (m - delta)))
        self.assertAlmostEqual(worst, 1.24, delta=0.01)  # log-odds sign vertices
        worst_entry = 0.0  # correlation-entry sign vertices |E_ij| = pi eps/8 (the class used in step (ii))
        for signs in itertools.product((1, -1), repeat=3):
            E = np.zeros((3, 3))
            for s_, (i, j) in zip(signs, L0):
                E[i, j] = E[j, i] = s_ * math.pi * eps / 8.0
            worst_entry = max(worst_entry, float(np.linalg.norm(np.linalg.inv(C + E) - np.linalg.inv(C), 2)))
        self.assertAlmostEqual(worst_entry, 1.47, delta=0.01)
        self.assertLess(worst_entry, delta / (m * (m - delta)))
        self.assertAlmostEqual(delta / (m * (m - delta)), 1.60, delta=0.01)
        # The general resolvent bound is attained only by an inadmissible E (nonzero diagonal, along v_min).
        w, V = np.linalg.eigh(C)
        Ebad = -0.5 * m * np.outer(V[:, 0], V[:, 0])
        self.assertGreater(float(np.max(np.abs(np.diag(Ebad)))), 0.0)
        err = float(np.linalg.norm(np.linalg.inv(C + Ebad) - np.linalg.inv(C), 2))
        self.assertAlmostEqual(err, 0.5 * m / (m * (m - 0.5 * m)), places=9)

    def test_hidden_variable_elimination_reverses_the_observed_loop_sign(self) -> None:
        """Sigma_OO^-1 = beta[Q_OO - Q_OH Q_HH^-1 Q_HO]; direct chi = -1, effective chi = +1."""
        cf = {(0, 1): Fr(-1, 50), (0, 2): Fr(3, 10), (1, 2): Fr(3, 10), (0, 3): Fr(1, 2), (1, 3): Fr(1, 2), (2, 3): Fr(0)}
        Qf = [[Fr(2) if i == j else Fr(0) for j in range(4)] for i in range(4)]
        for (i, j), v in cf.items():
            Qf[i][j] = Qf[j][i] = -v
        L, D = exact_ldl(Qf)
        self.assertTrue(all(d > 0 for d in D))  # exact positive definiteness (Q = L D L^T)
        self.assertEqual(D, [Fr(2), Fr(9999, 5000), Fr(193, 101), Fr(336, 193)])
        eff = [[Qf[i][j] - Qf[i][3] * Qf[3][j] / Qf[3][3] for j in range(3)] for i in range(3)]
        self.assertEqual(-eff[0][1], Fr(-1, 50) + Fr(1, 4) / 2)
        self.assertEqual(-eff[0][1], Fr(21, 200))
        self.assertEqual((eff[0][0], eff[1][1], eff[2][2]), (Fr(15, 8), Fr(15, 8), Fr(2)))
        direct = cf[(0, 1)] * cf[(0, 2)] * cf[(1, 2)]
        effective = (-eff[0][1]) * (-eff[0][2]) * (-eff[1][2])
        self.assertLess(direct, 0)
        self.assertGreater(effective, 0)
        # Independent float route: invert the full precision, keep the observed block, run the sign-odds pipeline.
        Q = np.array([[float(x) for x in row] for row in Qf])
        beta = 1.3
        Sigma_OO = np.linalg.inv(beta * Q)[:3, :3]
        self.assertTrue(np.allclose(np.linalg.inv(Sigma_OO), beta * np.array([[float(x) for x in r] for r in eff])))
        C = Sigma_OO / np.sqrt(np.outer(np.diag(Sigma_OO), np.diag(Sigma_OO)))
        C_rec = np.eye(3)
        for i, j in ((0, 1), (0, 2), (1, 2)):
            J = sign_mark_table(C[i, j])
            C_rec[i, j] = C_rec[j, i] = invert_sign_odds(J[0, 0] * J[1, 1] / (J[0, 1] * J[1, 0]))
        self.assertEqual(chi_from_corr(C_rec), +1)

    def test_lag_covariances_separate_two_langevins_with_equal_snapshots(self) -> None:
        """dq = -Q q dt + sqrt2 dW and dq = -q dt + sqrt(2 Sigma) dW share Sigma = Q^-1 but lag covariances
        e^{-Q t} Sigma and e^{-t} Sigma differ."""
        Q = np.array([[2.5, 0.02, -0.7], [0.02, 2.5, -0.7], [-0.7, -0.7, 2.5]])
        Sigma = np.linalg.inv(Q)
        S1 = solve_continuous_lyapunov(-Q, -2.0 * np.eye(3))
        S2 = solve_continuous_lyapunov(-np.eye(3), -2.0 * Sigma)
        self.assertTrue(np.allclose(S1, Sigma) and np.allclose(S2, Sigma))
        for t in (0.1, 0.5, 2.0):
            lag1, lag2 = expm(-Q * t) @ Sigma, math.exp(-t) * Sigma
            self.assertGreater(float(np.linalg.norm(lag1 - lag2)), 1e-3)
        # Monte Carlo with the exact OU transition confirms lag-1 covariance of the first process.
        rng = np.random.default_rng(4)
        dt, n = 0.5, 200_000
        F = expm(-Q * dt)
        Wcov = Sigma - F @ Sigma @ F.T
        Lc = np.linalg.cholesky(Wcov)
        x = np.zeros((n, 3))
        x[0] = np.linalg.cholesky(Sigma) @ rng.normal(size=3)
        noise = rng.normal(size=(n, 3)) @ Lc.T
        for k in range(1, n):
            x[k] = F @ x[k - 1] + noise[k]
        emp = (x[1:].T @ x[:-1]) / (n - 1)
        self.assertLess(float(np.max(np.abs(emp - F @ Sigma))), 0.01)
        self.assertGreater(float(np.max(np.abs(emp - math.exp(-dt) * Sigma))), 0.03)

    def test_clamping_two_sites_drives_the_third(self) -> None:
        """Clamp q1 = q2 = a with q3(0) = 0: q3dot(0) = c13 a + c23 a; q3 -> (c13+c23)a/k3 and q1 q3 != 0,
        so a coactivity-driven write is not selective to pair (1,2) unless c13 q1 + c23 q2 = 0."""
        k3, c12, c13, c23, a = 2.0, -0.1, 0.3, 0.25, 1.0
        Q = np.array([[2.0, -c12, -c13], [-c12, 2.0, -c23], [-c13, -c23, k3]])
        def run(q1, q2, T=10.0, dt=1e-3):
            q = np.array([q1, q2, 0.0])
            q3dot0 = float(-(Q @ q)[2])
            for _ in range(int(T / dt)):  # RK4 on the free coordinate, clamps re-imposed each step
                f = lambda x: -(Q @ np.array([q1, q2, x]))[2]
                x = q[2]
                k1 = f(x); k2 = f(x + 0.5 * dt * k1); k3_ = f(x + 0.5 * dt * k2); k4 = f(x + dt * k3_)
                q[2] = x + dt * (k1 + 2 * k2 + 2 * k3_ + k4) / 6
            return q3dot0, q
        q3dot0, q = run(a, a)
        self.assertAlmostEqual(q3dot0, (c13 + c23) * a, places=12)
        self.assertAlmostEqual(float(q[2]), (c13 + c23) * a / k3, places=6)
        self.assertGreater(abs(q[0] * q[2]), 0.1)  # coactivity on pair (1,3) at the clamped steady state
        q3dot0_b, q_b = run(a, -c13 * a / c23)  # balanced clamp c13 q1 + c23 q2 = 0 keeps q3 at 0
        self.assertAlmostEqual(q3dot0_b, 0.0, places=12)
        self.assertLess(abs(float(q_b[2])), 1e-12)

    def test_scalar_cubic_response_coefficient_is_readout_dependent(self) -> None:
        """tr(Q^-1), Q = k0 I - eps B, has eps^3 coefficient tr(B^3)/k0^4 = 6 c12 c23 c31/k0^4; a different declared
        quadratic readout W changes the coefficient, so the 'cubic response' is a property of (basis, readout)."""
        k0 = 2.0
        B = np.array([[0.0, 0.4, -0.3], [0.4, 0.0, 0.5], [-0.3, 0.5, 0.0]])
        self.assertAlmostEqual(float(np.trace(B @ B @ B)), 6 * 0.4 * 0.5 * (-0.3), places=14)
        def coeff3(W):
            eps = np.array([0.05, 0.1, 0.15, 0.2, 0.25, 0.3])
            y = [float(np.trace(W @ np.linalg.inv(k0 * np.eye(3) - e * B))) for e in eps]
            series = sum(float(np.trace(W @ np.linalg.matrix_power(B, n))) / k0 ** (n + 1) * eps ** n for n in range(4))
            resid = np.array(y) - series
            self.assertLess(float(np.max(np.abs(resid))), 0.01)
            return float(np.trace(W @ B @ B @ B)) / k0 ** 4
        self.assertAlmostEqual(coeff3(np.eye(3)), 6 * 0.4 * 0.5 * (-0.3) / k0 ** 4, places=14)
        self.assertNotAlmostEqual(coeff3(np.diag([1.0, 0.0, 0.0])), coeff3(np.eye(3)), places=4)

    def test_gibbs_inverse_precision_fails_for_noncommuting_hamiltonian(self) -> None:
        """calK = K + iH (not canon A), isotropic D = 2 tau I: tau K^-1 solves calK C + C calK^H = D iff [H, K^-1] = 0."""
        tau = 0.7
        K = np.array([[2.0, -0.6, 0.0], [-0.6, 2.0, -0.3], [0.0, -0.3, 1.5]], dtype=complex)
        H_nc = np.array([[0.0, 0.5, 0.2j], [0.5, 1.0, 0.0], [-0.2j, 0.0, -0.4]], dtype=complex)
        H_c = 0.8 * K + 0.3 * K @ K  # commutes with K
        for H, commuting in ((H_nc, False), (H_c, True)):
            calK = K + 1j * H
            C = solve_continuous_lyapunov(-calK, -2.0 * tau * np.eye(3))
            gibbs = tau * np.linalg.inv(K)
            self.assertEqual(bool(np.allclose(C, gibbs, atol=1e-10)), commuting)


# ---------------------------------------------------------------------------------------------------------------
# Part C: logarithmic coordinates, reflection, uniform references, and recovery
# ---------------------------------------------------------------------------------------------------------------

class ReflectionAndRecovery(unittest.TestCase):
    def test_log_coordinate_maps_commutation_and_volume_jacobian(self) -> None:
        rng = np.random.default_rng(21)
        for _ in range(200):
            h = rng.uniform(0.0, 0.95)
            r = rng.uniform(1e-3, 1.0)
            c = rng.uniform(0.05, 1.0)
            s, ell = to_sl(r, h)
            # T_c(s, ell) = (s - log c, ell)
            s2, l2 = to_sl(*tc_rh(c, r, h))
            self.assertAlmostEqual(s2, s - math.log(c), places=11)
            self.assertAlmostEqual(l2, ell, places=11)
            # Phi(s, ell) = (s - ell, -ell)
            s3, l3 = to_sl(*phi_rh(r, h))
            self.assertAlmostEqual(s3, s - ell, places=11)
            self.assertAlmostEqual(l3, -ell, places=11)
            # Phi T_c = T_c Phi, and Phi T_c Phi = T_c (not T_{1/c})
            a = phi_rh(*tc_rh(c, r, h))
            b = tc_rh(c, *phi_rh(r, h))
            self.assertAlmostEqual(a[0], b[0], places=12)
            self.assertAlmostEqual(a[1], b[1], places=12)
            back = phi_rh(*tc_rh(c, *phi_rh(r, h)))
            fwd = tc_rh(c, r, h)
            self.assertAlmostEqual(back[0], fwd[0], places=12)
            self.assertAlmostEqual(back[1], fwd[1], places=12)
            # Physical volume Jacobian of Phi: (r' dr' dh')/(r dr dh) = (1-h)/r = e^{-ell}
            eps = 1e-6
            J2 = np.array([[(phi_rh(r + eps, h)[k] - phi_rh(r - eps, h)[k]) / (2 * eps),
                            (phi_rh(r, h + eps)[k] - phi_rh(r, h - eps)[k]) / (2 * eps)] for k in range(2)])
            r_img = phi_rh(r, h)[0]
            self.assertAlmostEqual(r_img * abs(np.linalg.det(J2)) / r, math.exp(-ell), places=7)
        # Volume element in (s, ell, theta): r dr dh dtheta = e^{2 ell - 3 s} ds dell dtheta
        s, ell, eps = 0.7, -0.2, 1e-6
        Jsl = np.array([[(from_sl(s + eps, ell)[k] - from_sl(s - eps, ell)[k]) / (2 * eps),
                         (from_sl(s, ell + eps)[k] - from_sl(s, ell - eps)[k]) / (2 * eps)] for k in range(2)])
        self.assertAlmostEqual(from_sl(s, ell)[0] * abs(np.linalg.det(Jsl)), math.exp(2 * ell - 3 * s), places=8)
        # Coordinate exclusions: ell -> -inf on the axis (r -> 0), s -> +inf at the apex (h -> 1).
        self.assertLess(to_sl(1e-12, 0.3)[1], -20)
        self.assertGreater(to_sl(0.5, 1 - 1e-12)[0], 20)

    def test_uniform_reference_kl_identities_are_reference_mismatches(self) -> None:
        """D(Phi_* U_E || U_I) = 1 - log 2 and D(Phi_* U_I || U_E) = log 2 - 1/2, via E_{U_E}[ell] = 1,
        E_{U_I}[ell] = -1/2; each equals the KL obtained by pulling the reference back instead (bijection invariance)."""
        twopi = 2 * math.pi
        volE, volI = 2 * math.pi / 3, math.pi / 3
        # Expectations of ell under the uniform laws, in (r, D) with weight 2 pi r.
        EE = integrate.dblquad(lambda r, D: math.log(r / D) * twopi * r, 0, 1, lambda D: D, lambda D: 1)[0] / volE
        EI = integrate.dblquad(lambda r, D: math.log(r / D) * twopi * r, 0, 1, lambda D: 0, lambda D: D)[0] / volI
        self.assertAlmostEqual(EE, 1.0, places=8)
        self.assertAlmostEqual(EI, -0.5, places=8)
        # Route 1 (push the measure): density of Phi_* U_E on I at Phi(y) is e^{ell(y)}/volE; integrate over I directly.
        def push_E_density_on_I(r, D):  # point x = (r, D) in I; preimage y = Phi(x) = (D, r) in E has ell(y) = -ell(x)
            return math.exp(-math.log(r / D)) / volE
        kl1 = integrate.dblquad(lambda r, D: push_E_density_on_I(r, D) * math.log(push_E_density_on_I(r, D) * volI)
                                * twopi * r, 0, 1, lambda D: 1e-300, lambda D: D)[0]
        self.assertAlmostEqual(kl1, 1 - math.log(2), places=7)
        # Route 2 (pull the reference): D(U_E || Phi_* U_I) with Phi_* U_I density e^{ell(y)}... on E.
        def push_I_density_on_E(r, D):  # x in E, preimage Phi(x) = (D, r) in I has ell = -ell(x)
            return math.exp(-math.log(r / D)) / volI
        kl1b = integrate.dblquad(lambda r, D: (1 / volE) * math.log((1 / volE) / push_I_density_on_E(r, D)) * twopi * r,
                                 0, 1, lambda D: D, lambda D: 1)[0]
        self.assertAlmostEqual(kl1b, kl1, places=7)
        kl2 = integrate.dblquad(lambda r, D: push_I_density_on_E(r, D) * math.log(push_I_density_on_E(r, D) * volE)
                                * twopi * r, 0, 1, lambda D: D, lambda D: 1)[0]
        self.assertAlmostEqual(kl2, math.log(2) - 0.5, places=7)
        # Both pushed measures are probability measures (nothing is lost: Phi is a bijection E deg <-> I deg).
        m1 = integrate.dblquad(lambda r, D: push_E_density_on_I(r, D) * twopi * r, 0, 1, lambda D: 0, lambda D: D)[0]
        m2 = integrate.dblquad(lambda r, D: push_I_density_on_E(r, D) * twopi * r, 0, 1, lambda D: D, lambda D: 1)[0]
        self.assertAlmostEqual(m1, 1.0, places=8)
        self.assertAlmostEqual(m2, 1.0, places=8)

    def test_square_map_has_positive_kl_despite_exact_invertibility(self) -> None:
        """X ~ U(0,1), Y = X^2 (invertible on (0,1)): D(law Y || U(0,1)) = 1 - log 2."""
        f = lambda y: 0.5 / math.sqrt(y)
        kl = integrate.quad(lambda y: f(y) * math.log(f(y)), 0, 1, limit=200)[0]
        self.assertAlmostEqual(kl, 1 - math.log(2), places=8)
        xs = np.linspace(0.01, 0.99, 50)
        self.assertTrue(np.allclose(np.sqrt(xs ** 2), xs))

    def test_finite_recovery_needs_fiber_sized_side_memory(self) -> None:
        """Decoder(C(x), M(x)) = x for all x iff x -> (C(x), M(x)) is injective; the least |M| is max_z |C^-1(z)|."""
        X = list(range(6))
        for C in ((0, 0, 0, 1, 1, 2), (0, 1, 2, 3, 4, 5), (0, 0, 0, 0, 1, 1), (0,) * 6):
            fibre = max(C.count(z) for z in set(C))
            least = None
            for m_size in range(1, 7):
                if any(len({(C[x], M[x]) for x in X}) == len(X) for M in itertools.product(range(m_size), repeat=6)):
                    least = m_size
                    break
            self.assertEqual(least, fibre)

    def test_angular_average_is_equivariant_but_discards_angular_modes(self) -> None:
        """A f(r,h) = mean_theta f(r, theta, h) commutes with Phi and T_c (both fix theta) yet kills every m != 0
        mode; Phi acts invertibly on the averaged quotient, which still cannot reconstruct f."""
        thetas = np.linspace(0, 2 * math.pi, 512, endpoint=False)
        f1 = lambda r, th, h: r * (1 - h) + 0.0 * th
        f2 = lambda r, th, h: r * (1 - h) + 0.7 * r * math.cos(3 * th) * h
        avg = lambda f, r, h: float(np.mean([f(r, th, h) for th in thetas]))
        rng = np.random.default_rng(8)
        for _ in range(20):
            r, h, c = rng.uniform(0.1, 1.0), rng.uniform(0.0, 0.9), rng.uniform(0.2, 1.0)
            for f in (f1, f2):
                pull_phi = lambda rr, th, hh, f=f: f(*phi_rh(rr, hh)[:1], th, phi_rh(rr, hh)[1])
                self.assertAlmostEqual(avg(pull_phi, r, h), avg(f, *phi_rh(r, h)), places=12)
                pull_tc = lambda rr, th, hh, f=f: f(tc_rh(c, rr, hh)[0], th, tc_rh(c, rr, hh)[1])
                self.assertAlmostEqual(avg(pull_tc, r, h), avg(f, *tc_rh(c, r, h)), places=12)
            self.assertAlmostEqual(avg(f1, r, h), avg(f2, r, h), places=12)  # two fields, one average
        self.assertGreater(abs(f1(0.5, 0.0, 0.5) - f2(0.5, 0.0, 0.5)), 0.1)

    def test_endpoint_cocycle_is_flat_and_memory_update_breaks_it(self) -> None:
        """U(a,b) = U(a,c)U(c,b), invertible => U(a,b) = Q(a)Q(b)^-1 with Q(a) = U(a,o); closed loops are identity.
        A path-dependent memory variable gives a nontrivial loop."""
        rng = np.random.default_rng(31)
        pts = list(range(6))
        # A cocycle generated from arbitrary invertible steps on a chain: U(a,b) = g_a ... g_{b+1} for b <= a
        # (no Q is chosen). The theorem's direction: such a U equals Q(a)Q(b)^-1 with Q(a) = U(a, o), o = 0.
        g = {i: rng.normal(size=(3, 3)) + 3 * np.eye(3) for i in pts[1:]}
        def U(a, b):
            M = np.eye(3)
            for i in range(a, b, -1):
                M = M @ g[i]
            return M
        for a, b in itertools.product(pts, repeat=2):
            if b <= a:
                for c in range(b, a + 1):
                    self.assertTrue(np.allclose(U(a, b), U(a, c) @ U(c, b)))
                self.assertTrue(np.allclose(U(a, b), U(a, 0) @ np.linalg.inv(U(b, 0))))
        # Extended to all pairs by U(b, a) = U(a, b)^-1, every closed loop composes to the identity.
        Uall = lambda a, b: U(a, b) if b <= a else np.linalg.inv(U(b, a))
        for a, b, c in itertools.product(pts, repeat=3):
            self.assertTrue(np.allclose(Uall(a, b) @ Uall(b, c) @ Uall(c, a), np.eye(3)))
        # Memory update: a step a -> b multiplies by rot(z) and then advances z by (b - a)^2; the loop 0 -> 2 -> 0
        # returns to the same endpoints with a different z, so the round trip is not the identity.
        rot = lambda th: np.array([[math.cos(th), -math.sin(th)], [math.sin(th), math.cos(th)]])
        z, M = 0.0, np.eye(2)
        for a, b in ((0, 2), (2, 0)):
            M = rot(0.3 * z + (b - a)) @ M
            z += (b - a) ** 2
        self.assertGreater(float(np.linalg.norm(M - np.eye(2))), 0.5)


if __name__ == "__main__":
    unittest.main()

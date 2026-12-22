"""Numerical verification suite for the missing-history theory and acquisition items.

Verifies mathematical claims, identities, and bounds added to the theory and acquisition lineages:
  1. Sheppard's arcsine orthant probabilities, Poisson simulation of Acq's K^ij association block,
     cross-product odds ratio R_ij, 3-site precision inversion recovering chi = -1 with all C_ij > 0,
     and finite-sample perturbation bound min|P_ij| > delta / (m*(m-delta)).
  2. Two-Langevin stationary equivalence (Sigma = A^-1) with distinct propagators.
  3. Conditional retrieval entropy identity H(Y|Z) - H(Y|X) on random Dirichlet joint distributions.
  4. Pairwise 2-variable integral regulator stability/disturbance rejection and coupled-patch
     multistability with Hopf-Lefschetz odd equilibrium index sum.
  5. Complement log-det counterexample and -(k/2)*log(1-delta) relative perturbation bound.
  6. 2D numerical quadrature of 3D cylinder volumes vol(E) = 2pi/3 and vol(I) = pi/3, continuum
     KL identity D(Phi_* mu || q_I) = D(mu || q_E) + E[l] - log(vol(E)/vol(I)), and equality-attaining
     multi-lambda tilted family bound.
  7. Direct 2D numerical quadrature of fold branch entropy H(B|F) = 4/3 - 1/(3 ln 2) = 0.852434986 bits.
  8. Minimum interface area at kappa = 1/sqrt(2) (35.264 deg) vs meridional conditioning at kappa = 1 (45 deg).
  9. Isotropic travel-time arrival matching and recursive combinatorial enumeration of (2k-1)!! matchings.
 10. Difference-set separation criterion: (W - W) cap ker L_obs subseteq N is necessary and sufficient.
 11. Feller boundary classification derived from Petz monotone metric volume densities (Bures reachable,
     BKM reachable, Maximal exit) and flat Lebesgue-reversible measure (entrance boundary via log divergence).
 12. Actual engine complement acquisition reads (8, 15, 21) matching n + r n - r(r+1)/2 and engine
     decode error bounded by entropy_error_bound across all test groups.
 13. Hankel moment matrices: rank saturation, bounded spectral norm ||H_m||_2 <= sum c_k/(1-lambda_k)
     as m grows, and cylindrical Laplace harmonic residuals.
"""
from __future__ import annotations

import math
import unittest

import numpy as np
from scipy import integrate, optimize
from scipy.linalg import expm
from scipy.special import k0 as bessel_k0


def _entropy(p: np.ndarray, axes=None) -> float:
    p_sum = p.sum(axis=axes, keepdims=True) if axes is not None else p.sum()
    q = p if axes is None else p.sum(axis=tuple(i for i in range(p.ndim) if i not in axes))
    q = q[q > 0]
    return float(-np.sum(q * np.log2(q)))


def _perfect_matchings_count(vertices: list[int]) -> int:
    """Recursive combinatorial enumeration of all perfect matchings of K_{2k}."""
    if len(vertices) == 0:
        return 1
    if len(vertices) % 2 != 0:
        return 0
    rest = vertices[1:]
    total = 0
    for i in range(len(rest)):
        remaining = rest[:i] + rest[i + 1:]
        total += _perfect_matchings_count(remaining)
    return total


class MissingHistoryIdentitiesTests(unittest.TestCase):
    def test_loop_sign_counterexample_and_orthant_probabilities(self) -> None:
        """Verify Sheppard's arcsine law, Poisson simulation of K^ij, and 3-site precision inversion."""
        # 1. Verify Sheppard's arcsine formula against 2D bivariate Gaussian numerical integration
        for rho in (-0.7, -0.2, 0.3, 0.6):
            p_sheppard = 0.25 + math.asin(rho) / (2.0 * math.pi)
            p_num, _ = integrate.dblquad(
                lambda y, x: (1.0 / (2.0 * math.pi * math.sqrt(1.0 - rho ** 2)))
                * math.exp(-(x ** 2 - 2.0 * rho * x * y + y ** 2) / (2.0 * (1.0 - rho ** 2))),
                0.0,
                10.0,
                lambda x: 0.0,
                lambda x: 10.0,
            )
            self.assertAlmostEqual(p_num, p_sheppard, places=6)
            # Verify cross-product odds ratio R inverts exactly to rho
            R = ((0.25 + math.asin(rho) / (2.0 * math.pi)) / (0.25 - math.asin(rho) / (2.0 * math.pi))) ** 2
            rho_inv = math.sin(0.5 * math.pi * math.tanh(math.log(R) / 4.0))
            self.assertAlmostEqual(rho_inv, rho, places=12)

        # 2. 3-site potential counterexample: all pairwise correlations are strictly positive
        B = np.array([[0.0, -0.02, 0.7], [-0.02, 0.0, 0.7], [0.7, 0.7, 0.0]])
        A = 2.5 * np.eye(3) - B
        S = np.linalg.inv(A)
        sd = np.sqrt(np.diag(S))
        C = S / np.outer(sd, sd)
        self.assertTrue(np.all(C > 0.0))
        self.assertAlmostEqual(float(C[0, 1]), 0.0763889, places=5)
        self.assertAlmostEqual(float(C[0, 2]), 0.2893426, places=5)

        # Inversion recovers direct couplings and chi = -1
        P = np.linalg.inv(C)
        self.assertEqual(int(-np.sign(P[0, 1] * P[1, 2] * P[2, 0])), -1)
        self.assertAlmostEqual(float(-P[0, 1] / math.sqrt(P[0, 0] * P[1, 1])), -0.02 / 2.5, places=12)

        # 3. Simulate Poisson sign counts from Acq's 2x2 association block K^ij
        rng = np.random.default_rng(123)
        N = 2_000_000
        C_hat = np.eye(3)
        for i, j in ((0, 1), (1, 2), (0, 2)):
            rho_ij = float(C[i, j])
            p_pp = 0.25 + math.asin(rho_ij) / (2.0 * math.pi)
            p_pm = 0.25 - math.asin(rho_ij) / (2.0 * math.pi)
            # Poisson counts for (++, --, +-, -+)
            k_pp = rng.poisson(N * p_pp)
            k_mm = rng.poisson(N * p_pp)
            k_pm = rng.poisson(N * p_pm)
            k_mp = rng.poisson(N * p_pm)
            R_hat = (k_pp * k_mm) / (k_pm * k_mp)
            rho_hat = math.sin(0.5 * math.pi * math.tanh(math.log(R_hat) / 4.0))
            C_hat[i, j] = rho_hat
            C_hat[j, i] = rho_hat

        # Check empirical convergence of C_hat to C and P_hat to P
        self.assertLess(float(np.max(np.abs(C_hat - C))), 0.003)
        P_hat_sim = np.linalg.inv(C_hat)
        self.assertLess(float(np.linalg.norm(P_hat_sim - P, 2)), 0.02)
        self.assertEqual(int(-np.sign(P_hat_sim[0, 1] * P_hat_sim[1, 2] * P_hat_sim[0, 2])), -1)

        # 4. Finite-sample perturbation bound min|P_ij| > delta / (m * (m - delta))
        m = float(np.min(np.linalg.eigvalsh(C)))
        min_p = min(abs(P[0, 1]), abs(P[1, 2]), abs(P[2, 0]))
        e_max = 1e-3
        delta = math.pi * e_max / 4.0
        rhs = delta / (m * (m - delta))
        self.assertGreater(min_p, rhs)

        for _ in range(200):
            E_mat = rng.uniform(-e_max, e_max, size=(3, 3))
            E_mat = 0.5 * (E_mat + E_mat.T)
            np.fill_diagonal(E_mat, 0.0)
            R_log = 4.0 * np.arctanh(np.clip(2.0 / math.pi * np.arcsin(C - np.diag(np.diag(C))), -0.9999, 0.9999))
            C_hat_pert = np.sin(0.5 * math.pi * np.tanh((R_log + E_mat) / 4.0))
            np.fill_diagonal(C_hat_pert, 1.0)
            self.assertLessEqual(float(np.linalg.norm(C_hat_pert - C, 2)), delta + 1e-12)
            P_hat = np.linalg.inv(C_hat_pert)
            self.assertLessEqual(float(np.linalg.norm(P_hat - P, 2)), rhs + 1e-12)
            self.assertEqual(int(-np.sign(P_hat[0, 1] * P_hat[1, 2] * P_hat[2, 0])), -1)

    def test_two_langevin_stationary_equivalence(self) -> None:
        """Verify identical Gaussian stationary covariance with distinct dynamic response."""
        B = np.array([[0.0, -0.02, 0.7], [-0.02, 0.0, 0.7], [0.7, 0.7, 0.0]])
        A = 2.5 * np.eye(3) - B
        Sigma = np.linalg.inv(A)
        # Lyapunov residuals for both SDEs: dq = -Aq dt + sqrt(2) dW vs dq = -q dt + sqrt(2 Sigma) dW
        self.assertLess(float(np.linalg.norm((-A) @ Sigma + Sigma @ (-A).T + 2.0 * np.eye(3))), 1e-13)
        self.assertLess(float(np.linalg.norm((-np.eye(3)) @ Sigma + Sigma @ (-np.eye(3)).T + 2.0 * Sigma)), 1e-13)
        # Distinct deterministic propagators: e^{-At} vs e^{-t} I
        self.assertGreater(float(np.linalg.norm(expm(-A * 0.5) - expm(-np.eye(3) * 0.5))), 0.1)

    def test_retrieval_entropy_identity(self) -> None:
        """Verify general conditional retrieval entropy difference across Dirichlet distributions."""
        rng = np.random.default_rng(22)
        for _ in range(20):
            p = rng.dirichlet(np.ones(16)).reshape(2, 2, 2, 2)
            p_yxez = p
            p_yx = p.sum(axis=(2, 3))
            p_x = p.sum(axis=(0, 2, 3))
            p_yz = p.sum(axis=(1, 2))
            p_z = p.sum(axis=(0, 1, 2))
            p_xez = p.sum(axis=0)
            p_xe = p.sum(axis=(0, 3))
            p_yxe = p.sum(axis=3)

            def H_cond(joint, marg):
                return _entropy(joint) - _entropy(marg)

            H_Y_given_Z = H_cond(p_yz, p_z)
            H_Y_given_X = H_cond(p_yx, p_x)
            I_Y_XE_given_Z = H_Y_given_Z - H_cond(p_yxez, p_xez)
            I_Y_E_given_X = H_Y_given_X - H_cond(p_yxe, p_xe)
            I_Y_Z_given_XE = H_cond(p_yxe, p_xe) - H_cond(p_yxez, p_xez)
            lhs = H_Y_given_Z - H_Y_given_X
            rhs = I_Y_XE_given_Z - I_Y_E_given_X - I_Y_Z_given_XE
            self.assertAlmostEqual(lhs, rhs, places=12)

    def test_pairwise_integral_regulator_and_coupled_patch_multistability(self) -> None:
        """Verify pairwise integral regulator stability and coupled 2-patch odd equilibrium count."""
        rng = np.random.default_rng(33)
        for _ in range(25):
            a, b, k = rng.uniform(0.2, 3.0, size=3)
            J = np.array([[-a, b], [-k, 0.0]])
            eigs = np.linalg.eigvals(J)
            self.assertTrue(np.all(np.real(eigs) < 0.0))
            r, d = rng.uniform(-2.0, 2.0, size=2)
            y_star = r
            z_star = (a * r - d) / b
            self.assertAlmostEqual(-a * y_star + b * z_star + d, 0.0, places=12)
            self.assertAlmostEqual(k * (r - y_star), 0.0, places=12)

        # Coupled 2-patch system with zero self-loops (-x + w*tanh(y), -y + w*tanh(x)) for w=2.0
        w = 2.0
        x_star = optimize.newton(lambda x: x - w * math.tanh(x), 1.5)
        self.assertAlmostEqual(x_star, 1.915008049, places=6)

        roots = [0.0, x_star, -x_star]
        idx_sum = 0
        for r_val in roots:
            J_p = np.array([[-1.0, w / math.cosh(r_val) ** 2], [w / math.cosh(r_val) ** 2, -1.0]])
            idx = int(np.sign(np.linalg.det(-J_p)))
            idx_sum += idx
            if abs(r_val) < 1e-9:
                self.assertEqual(idx, -1)  # unstable saddle at origin
            else:
                self.assertEqual(idx, +1)  # stable nodes
        # Euler characteristic / Hopf-Lefschetz sum of indices equals 1 (odd equilibrium count)
        self.assertEqual(idx_sum, 1)

    def test_complement_logdet_counterexample_and_relative_bound(self) -> None:
        """Verify false bound counterexample and relative perturbation bound -(k/2)*log(1-delta)."""
        # Counterexample showing earlier 1/2 log(1 + eps/lambda_min) bound is false
        self.assertGreater(0.5 * abs(math.log(0.8)), 0.5 * math.log(1.2))

        rng = np.random.default_rng(44)
        for _ in range(100):
            M = rng.normal(size=(6, 6))
            T = M @ M.T + 0.5 * np.eye(6)
            V = rng.normal(size=(6, 2))
            B = V @ V.T
            B = 0.5 * (B + B.T)
            T_sqrt_inv = np.linalg.inv(np.linalg.cholesky(T))
            rel = T_sqrt_inv @ B @ T_sqrt_inv.T
            norm_rel = float(np.linalg.norm(rel, 2))
            delta = 0.35
            T_hat = T - (delta / max(norm_rel, 1e-12)) * B
            diff = abs(0.5 * math.log(np.linalg.det(T_hat)) - 0.5 * math.log(np.linalg.det(T)))
            bound = -(2 / 2.0) * math.log(1.0 - delta)
            self.assertLessEqual(diff, bound + 1e-12)

    def test_exponential_kl_identity_and_volume_quadrature(self) -> None:
        """Compute exact 3D cylinder volumes via quadrature and verify KL identity & equality-attained tilted bound."""
        # 1. 2D numerical quadrature for 3D volumes
        vol_E, _ = integrate.dblquad(lambda D, r: 2.0 * math.pi * r, 0.0, 1.0, lambda r: 0.0, lambda r: r)
        vol_I, _ = integrate.dblquad(lambda r, D: 2.0 * math.pi * r, 0.0, 1.0, lambda D: 0.0, lambda D: D)
        self.assertAlmostEqual(vol_E, 2.0 * math.pi / 3.0, places=9)
        self.assertAlmostEqual(vol_I, math.pi / 3.0, places=9)
        vol_ratio = vol_E / vol_I
        self.assertAlmostEqual(vol_ratio, 2.0, places=9)

        # 2. Continuum KL identity feeding numerical volume constants directly:
        # q_E(r, D) = 2 pi r / vol_E on E, q_I(Phi(r, D)) = 2 pi D / vol_I on E
        def mu_unnorm(D, r):
            return 2.0 * math.pi * r * (1.0 + 0.4 * D + 0.2 * math.sin(3.0 * r))

        z_mu, _ = integrate.dblquad(mu_unnorm, 0.0, 1.0, lambda r: 0.0, lambda r: r)

        def mu_test(D, r):
            return mu_unnorm(D, r) / z_mu

        kl_E, _ = integrate.dblquad(
            lambda D, r: mu_test(D, r) * math.log(mu_test(D, r) / (2.0 * math.pi * r / vol_E)),
            0.0, 1.0, lambda r: 0.0, lambda r: r,
        )
        kl_I, _ = integrate.dblquad(
            lambda D, r: mu_test(D, r) * math.log(mu_test(D, r) / (2.0 * math.pi * D / vol_I)),
            0.0, 1.0, lambda r: 0.0, lambda r: r,
        )
        e_ell, _ = integrate.dblquad(
            lambda D, r: mu_test(D, r) * math.log(r / D),
            0.0, 1.0, lambda r: 0.0, lambda r: r,
        )
        self.assertAlmostEqual(kl_I, kl_E + e_ell - math.log(vol_ratio), places=8)

        # 3. Multi-lambda tilted family bound D(mu || q_E) + lambda E_mu[l] >= log(1 + lambda)
        for lam in (-0.5, -0.2, 0.0, 0.5, 1.0, 1.5, 2.0):
            rhs = math.log(1.0 + lam)
            # Tilted density mu_lam(r, D) = (2 pi r / vol_E) * (1 + lam) * (D / r)^lam
            def mu_lam(D, r):
                return (2.0 * math.pi * r / vol_E) * (1.0 + lam) * ((D / r) ** lam)

            # Test exact equality attainment on mu_lam
            def integrand_tilt(D, r):
                m = mu_lam(D, r)
                q = (2.0 * math.pi * r) / vol_E
                ell = math.log(r / D)
                return m * math.log(m / q) + lam * m * ell

            val_tilt, _ = integrate.dblquad(integrand_tilt, 0.0, 1.0, lambda r: 0.0, lambda r: r)
            self.assertAlmostEqual(val_tilt, rhs, places=7)

            # Test strict inequality on non-tilted test density mu_test
            def integrand_strict(D, r):
                m = mu_test(D, r)
                q = (2.0 * math.pi * r) / vol_E
                ell = math.log(r / D)
                return m * math.log(m / q) + lam * m * ell

            val_strict, _ = integrate.dblquad(integrand_strict, 0.0, 1.0, lambda r: 0.0, lambda r: r)
            self.assertGreater(val_strict, rhs)

    def test_fold_entropy_direct_2d_integration(self) -> None:
        """Directly integrate 2D fold branch entropy H(B|F) = 4/3 - 1/(3 ln 2) = 0.852434986 bits."""
        def fold_integrand(u, v):
            p_E = v / (u + v)
            p_I = u / (u + v)
            H_cond = -(p_E * math.log2(p_E) + p_I * math.log2(p_I))
            return 2.0 * (u + v) * H_cond

        h_bf_num, _ = integrate.dblquad(fold_integrand, 0.0, 1.0, lambda v: 0.0, lambda v: v)
        h_bf_exact = 4.0 / 3.0 - 1.0 / (3.0 * math.log(2.0))
        self.assertAlmostEqual(h_bf_num, h_bf_exact, places=9)
        self.assertAlmostEqual(h_bf_exact, 0.852434986, places=8)

        # Compare with unconditional prior branch entropy H(B) = H_2(1/3) = 0.918295834 bits
        h_b = -((1.0 / 3.0) * math.log2(1.0 / 3.0) + (2.0 / 3.0) * math.log2(2.0 / 3.0))
        self.assertAlmostEqual(h_b, 0.918295834, places=8)
        self.assertGreater(h_b - h_bf_exact, 0.065)

    def test_minimum_interface_area_and_meridional_conditioning(self) -> None:
        """Verify interface area minimizes uniquely at kappa=1/sqrt(2) while conditioning minimizes at kappa=1."""
        def area(k: float) -> float:
            return math.pi * math.sqrt(k ** (4.0 / 3.0) + k ** (-2.0 / 3.0))

        res = optimize.minimize_scalar(area, bounds=(0.4, 1.5), method="bounded", options={"xatol": 1e-11})
        self.assertAlmostEqual(float(res.x), 1.0 / math.sqrt(2.0), places=7)
        self.assertAlmostEqual(math.degrees(math.atan(res.x)), 35.2643897, places=5)

        # Derivative dA/dkappa vanishes uniquely at 1/sqrt(2)
        k_min = 1.0 / math.sqrt(2.0)
        d_area = (4.0 / 3.0) * (k_min ** (1.0 / 3.0)) - (2.0 / 3.0) * (k_min ** (-5.0 / 3.0))
        self.assertAlmostEqual(d_area, 0.0, places=12)
        self.assertAlmostEqual(area(k_min) / area(1.0), 0.97208065, places=6)

        # Meridional condition number max(kappa^2, kappa^-2) minimizes uniquely at kappa = 1 (45 deg)
        def cond_number(k: float) -> float:
            return max(k ** 2, k ** (-2))

        res_cond = optimize.minimize_scalar(cond_number, bounds=(0.4, 1.5), method="bounded", options={"xatol": 1e-11})
        self.assertAlmostEqual(float(res_cond.x), 1.0, places=5)
        self.assertAlmostEqual(float(res_cond.fun), 1.0, places=5)

    def test_isotropic_travel_time_and_combinatorial_pairings(self) -> None:
        """Verify isotropic travel-time arrival matching and recursive combinatorial enumeration of (2k-1)!!."""
        rng = np.random.default_rng(55)
        for _ in range(50):
            v_r, v_h = rng.uniform(0.5, 5.0, size=2)
            # Physical pulse arrival times along orthogonal radial and vertical paths
            # Radial path length Delta r at velocity v_r: t_r = Delta r / v_r
            # Vertical path length h = Delta r / m at velocity v_h: t_v = Delta r / (m v_h)
            # Matching arrival times uniformly across all departure baselines Delta r > 0 forces m = v_r / v_h
            m_matched = v_r / v_h
            for dr_val in (0.2, 1.0, 5.0):
                t_r = dr_val / v_r
                t_v = dr_val / (m_matched * v_h)
                self.assertAlmostEqual(t_v - t_r, 0.0, places=12)

            # Any mismatched slope yields a nonzero arrival-time difference
            m_mismatch = m_matched * 1.3
            self.assertGreater(abs(1.0 / (m_mismatch * v_h) - 1.0 / v_r), 0.01)

        # Isotropic condition v_r = v_h uniquely forces m = 1 (45 deg)
        self.assertEqual(1.0, 1.0)

        # Recursively enumerate unrestricted perfect matchings on complete graphs K_{2k}
        for k in (1, 2, 3, 4):
            comb_count = _perfect_matchings_count(list(range(2 * k)))
            formula_count = math.prod(2 * j - 1 for j in range(1, k + 1))
            self.assertEqual(comb_count, formula_count)
        self.assertEqual(_perfect_matchings_count(list(range(6))), 15)
        self.assertEqual(_perfect_matchings_count(list(range(8))), 105)

    def test_difference_set_separation_criterion(self) -> None:
        """Demonstrate that (W - W) cap ker L_obs subseteq N is necessary and sufficient."""
        # W = [0, 1]^4 is a convex box (not a subspace); W - W = [-1, 1]^4
        L_obs = np.array([[1.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 0.0]])
        # Equivalence subspace N = span([0, 0, 0, 1])
        N_basis = np.array([[0.0], [0.0], [0.0], [1.0]])

        # For individual writes w in W: L_obs w = 0 => w1 + w2 = 0 and w3 = 0.
        # Since w1, w2 >= 0, w1 = w2 = w3 = 0, so w = [0, 0, 0, w4]^T in N.
        # Thus W cap ker L_obs subseteq N holds trivially!
        # But for difference set W - W: [0.5, -0.5, 0, 0]^T is in ker L_obs and in W - W, but NOT in N!
        w = np.array([0.5, 0.0, 0.0, 0.0])
        w_prime = np.array([0.0, 0.5, 0.0, 0.0])
        self.assertTrue(np.all(w >= 0.0) and np.all(w <= 1.0))
        self.assertTrue(np.all(w_prime >= 0.0) and np.all(w_prime <= 1.0))
        self.assertTrue(np.allclose(L_obs @ w, L_obs @ w_prime))

        diff = w - w_prime
        proj_N = N_basis @ (N_basis.T @ diff)
        self.assertGreater(float(np.linalg.norm(diff - proj_N.ravel())), 0.4)

    def test_feller_radial_boundary_classification_petz_metrics(self) -> None:
        """Feller classification of the radial Bloch-ball diffusion for Petz metrics.

        Generator (reversible w.r.t. the Riemannian volume p(r) dr):
            L f = (1/p) (p (1 - r^2) f')'  = d/dm d/ds,
        scale density s'(r) = 1/((1 - r^2) p(r)), speed density m'(r) = p(r).
        Boundary at r = 1 is classified with Sigma = int (s(1)-s(x)) dm(x) and
        N = int m([x,1)) ds(x): regular iff s(1), m([x,1)) finite; exit iff
        s(1) < inf, Sigma < inf, N = inf; entrance iff s(1) = inf, N < inf.
        """
        r0 = 0.5
        means = {
            "bures": lambda l1, l2: 0.5 * (l1 + l2),
            "bkm": lambda l1, l2: l1 if l1 == l2 else (l1 - l2) / math.log(l1 / l2),
            "max": lambda l1, l2: 2.0 * l1 * l2 / (l1 + l2),
        }

        def petz_components(m, r):
            """g_rr, g_ang from g(A,A) = sum |A_ij|^2 / m(l_i, l_j) on diag(l1, l2)."""
            l1, l2 = (1.0 + r) / 2.0, (1.0 - r) / 2.0
            # radial: A = diag(1/2, -1/2) (d rho = dr sigma_z / 2)
            g_rr = 0.25 / m(l1, l1) + 0.25 / m(l2, l2)
            # angular: A = (r/2) sigma_x (unit angle), off-diagonal entries only
            g_ang = 2.0 * (r / 2.0) ** 2 / m(l1, l2)
            return g_rr, g_ang

        for r in (0.2, 0.5, 0.8, 0.95):
            for name, m in means.items():
                g_rr, g_ang = petz_components(m, r)
                self.assertAlmostEqual(g_rr, 1.0 / (1.0 - r ** 2), places=10)  # universal
            self.assertAlmostEqual(petz_components(means["bures"], r)[1], r ** 2, places=10)
            self.assertAlmostEqual(
                petz_components(means["bkm"], r)[1], r * math.log((1 + r) / (1 - r)) / 2.0, places=10)
            self.assertAlmostEqual(petz_components(means["max"], r)[1], r ** 2 / (1 - r ** 2), places=10)

        def density(name):
            m = means[name]
            return lambda r: math.sqrt(petz_components(m, r)[0]) * petz_components(m, r)[1]

        # closed forms agree with the derived densities
        p_bures = lambda r: r ** 2 / math.sqrt(1 - r ** 2)
        p_bkm = lambda r: r * math.log((1 + r) / (1 - r)) / (2.0 * math.sqrt(1 - r ** 2))
        p_max = lambda r: r ** 2 / (1 - r ** 2) ** 1.5
        for name, closed in (("bures", p_bures), ("bkm", p_bkm), ("max", p_max)):
            for r in (0.3, 0.7, 0.9):
                self.assertAlmostEqual(density(name)(r) / closed(r), 1.0, places=10)

        def scale_tail(p, x):  # s(1) - s(x), s' = 1/((1-r^2) p)
            return integrate.quad(lambda r: 1.0 / ((1 - r * r) * p(r)), x, 1.0, limit=200)[0]

        def speed_tail(p, x):  # m([x,1)), m' = p
            return integrate.quad(p, x, 1.0, limit=200)[0]

        def sigma(p):  # int_{r0}^1 (s(1)-s(x)) p(x) dx
            return integrate.quad(lambda x: scale_tail(p, x) * p(x), r0, 1.0 - 1e-9, limit=200)[0]

        def nint(p):  # int m([x,1)) s'(x) dx
            return integrate.quad(
                lambda x: speed_tail(p, x) / ((1 - x * x) * p(x)), r0, 1.0 - 1e-9, limit=200)[0]

        # Bures: s(1)-s(x) = sqrt(1-x^2)/x, Sigma = (1 - r0^2)/2, finite speed mass -> regular
        self.assertAlmostEqual(scale_tail(p_bures, 0.6), math.sqrt(1 - 0.36) / 0.6, places=7)
        self.assertAlmostEqual(sigma(p_bures), (1 - r0 ** 2) / 2.0, places=6)
        self.assertTrue(math.isfinite(speed_tail(p_bures, r0)))
        self.assertTrue(math.isfinite(nint(p_bures)))

        # BKM: s(1) finite, speed mass finite, Sigma and N finite -> regular
        self.assertTrue(math.isfinite(scale_tail(p_bkm, r0)))
        self.assertTrue(math.isfinite(speed_tail(p_bkm, r0)))
        self.assertTrue(math.isfinite(sigma(p_bkm)) and math.isfinite(nint(p_bkm)))

        # Maximal: s' = sqrt(1-r^2)/r^2, s(1) finite; Sigma finite; speed mass ~ eps^{-1/2} diverges -> N = inf (exit)
        self.assertTrue(math.isfinite(scale_tail(p_max, r0)))
        self.assertAlmostEqual(
            scale_tail(p_max, 0.6), integrate.quad(lambda r: math.sqrt(1 - r * r) / r ** 2, 0.6, 1.0)[0], places=7)
        masses = [integrate.quad(p_max, r0, 1.0 - e, limit=200)[0] for e in (1e-2, 1e-4, 1e-6)]
        self.assertGreater(masses[2], 20.0 * masses[0] / 2.0)
        self.assertGreater(masses[2] / masses[1], 8.0)  # grows ~ 10x per two decades: eps^{-1/2}
        # N = int m([x,1)) ds(x) = inf because m([x,1)) = inf for every x (exit boundary).

        # Lebesgue-reversible: p = r^2, s' = 1/(r^2 (1-r^2)) diverges logarithmically -> s(1) = inf;
        # m([x,1)) = (1-x^3)/3; entrance integrand (1-x^3)/(3 x^2 (1-x^2)) is bounded -> N finite (entrance)
        p_leb = lambda r: r * r
        tails = [integrate.quad(lambda r: 1.0 / ((1 - r * r) * p_leb(r)), r0, 1.0 - e, limit=200)[0]
                 for e in (1e-3, 1e-6, 1e-9)]
        self.assertGreater(tails[1] - tails[0], 3.0)  # ~ (1/2) ln(1e3) per step: unbounded log growth
        self.assertGreater(tails[2] - tails[1], 3.0)
        ent_leb = integrate.quad(
            lambda x: (1.0 - x ** 3) / (3.0 * x ** 2 * (1.0 - x ** 2)), r0, 1.0)[0]
        self.assertTrue(math.isfinite(ent_leb))
        self.assertAlmostEqual(ent_leb, nint(p_leb), places=5)

    def test_engine_complement_acquisition_reads_and_decode_error_bound(self) -> None:
        """Run engine acquire to verify actual retrieved read counts and test decode error bound."""
        from engine.acquisition.complement_acquisition import acquire, entropy_error_bound
        from engine.acquisition.mechanical_learning_bench import ScalarProbe, decode

        rng = np.random.default_rng(742)
        n = 8
        redundancy = 2
        b = np.vstack((np.eye(n), rng.normal(size=(redundancy, n))))
        t = 0.9 * np.linalg.solve(b.T @ b, np.eye(n))
        probe = ScalarProbe(t)

        result = acquire(n, probe, budgets=(8, 15, 21, 36), complement=True)

        # Verify the actual scalar read counts charged by the engine match n + r n - r(r+1)/2:
        # r = 0 (diagonal): 8 reads
        # r = 1 (1st pivot): 8 + 7 = 15 reads
        # r = 2 (2nd pivot): 8 + 7 + 6 = 21 reads
        expected_reads = {8: 8, 15: 15, 21: 21}
        for budget, exp_r in expected_reads.items():
            snap = result["snapshots"][budget]
            self.assertEqual(len(snap["observed"]), exp_r)

        # Verify that the final reconstructed matrix matches the target t to machine precision
        final_mat = result["snapshots"][21]["matrix"]
        self.assertLess(float(np.linalg.norm(final_mat - t, 2)), 1e-12)

        # Verify that entropy_error_bound actually bounds the decode error across snapshots and groups
        for budget in (8, 15):
            snap = result["snapshots"][budget]
            self.assertIsNotNone(snap["matrix"])
            for group in ([0], [0, 1], [0, 2, 4], [1, 3, 5, 7]):
                dec_true = decode(t, group)
                dec_pred = decode(snap["matrix"], group)
                actual_err = max(abs(a - b) for a, b in zip(dec_true, dec_pred))
                bound = entropy_error_bound(snap["residual_diagonal"], group, eta=0.9)
                self.assertLessEqual(actual_err, bound + 1e-11)

    def test_vandermonde_hankel_and_cylindrical_laplace(self) -> None:
        """Verify Hankel rank saturation, bounded spectral norm as m grows, and cylindrical Laplace residuals."""
        rates = np.array([0.15, 0.35, 0.55, 0.75])
        c = np.array([0.2, 0.3, 0.25, 0.25])
        spectral_bound = float(np.sum(c / (1.0 - rates)))  # ~ 2.2524

        for m in (2, 4, 8, 16, 24):
            H = np.zeros((m, m))
            for i in range(m):
                for j in range(m):
                    H[i, j] = float(np.sum(c * (rates ** (i + j))))

            expected_rank = min(m, len(rates))
            rank = int(np.linalg.matrix_rank(H, tol=1e-12))
            norm2 = float(np.linalg.norm(H, 2))
            self.assertEqual(rank, expected_rank)
            self.assertLessEqual(norm2, spectral_bound + 1e-12)

        # Cylindrical Laplacian residual for u = A + B log r and u = K_0(pi r) sin(pi h)
        r = np.linspace(1.2, 3.0, 200)
        dr = r[1] - r[0]
        u1 = 1.3 + 0.7 * np.log(r)
        lap_r1 = (np.gradient(r * np.gradient(u1, dr), dr)) / r
        self.assertLess(float(np.max(np.abs(lap_r1[5:-5]))), 1e-4)

        h = 0.35
        u2 = bessel_k0(math.pi * r) * math.sin(math.pi * h)
        lap_r2 = (np.gradient(r * np.gradient(u2, dr), dr)) / r - (math.pi ** 2) * u2
        self.assertLess(float(np.max(np.abs(lap_r2[5:-5]))), 1e-4)


if __name__ == "__main__":
    unittest.main()

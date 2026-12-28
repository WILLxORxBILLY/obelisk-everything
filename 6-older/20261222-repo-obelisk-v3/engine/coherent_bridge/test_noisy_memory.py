"""Tests for noisy constitutive memory: stationary-noise centering, reference analysis, certificates, model A."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    from scipy.linalg import expm, solve_continuous_lyapunov
    from scipy.optimize import brentq
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge import noisy_memory as nm
    from engine.coherent_bridge.constitutive_memory import (
        ConstitutiveMemorySystem,
        g_coupling,
        g_prime,
        well,
        well_prime,
    )
    from engine.coherent_bridge.obelisk_system import ProcessNoise, anomalous_covariance, complex_covariance
    from engine.coherent_bridge.smooth_profiles import SmoothCell

ORDERS = (16, 12, 32)
K0 = 1.8


def _cells():
    return [SmoothCell(0.60, 0.30, 0.0), SmoothCell(0.60, 0.30, 0.9),
            SmoothCell(0.45, 0.15, 2.6), SmoothCell(0.80, 0.20, 4.2)]


def _sys(**kw):
    return ConstitutiveMemorySystem("Noisy memory axiom A", _cells(), [(0, 1)], k0=K0, orders=ORDERS, **kw)


def _H(s):
    return s.build_hamiltonian(poly_coeffs=(0.0, 0.3), residual_mode="antisymmetric", theta_flow=0.4)


def _fixed_at_minus_one(pn, H):
    probe = _sys()
    probe.set_gaussian_state(np.zeros(4), probe.stationary_covariance(H, process_noise=pn,
                                                                       K_loss=probe.generator(np.array([-1.0]))))
    return _sys(R_bg=probe.R)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class CenteringInterfaceTests(unittest.TestCase):
    def test_defaults_unchanged_and_opt_in_is_explicit(self) -> None:
        self.assertEqual(_sys().centering, "none")
        self.assertEqual(_sys(R_bg=np.zeros((4, 4))).centering, "fixed_background")
        pn = ProcessNoise.distributed(0.2)
        self.assertEqual(_sys(noise_reference=pn).centering, "stationary_noise")
        with self.assertRaisesRegex(ValueError, "choose one centering"):
            _sys(R_bg=np.zeros((4, 4)), noise_reference=pn)
        with self.assertRaisesRegex(ValueError, "only used with noise_reference"):
            _sys(reference_H=np.eye(4))
        with self.assertRaisesRegex(ValueError, "exactly one declared native pair"):
            ConstitutiveMemorySystem("A", _cells(), [(0, 1), (2, 3)], k0=4.0, orders=ORDERS, noise_reference=pn)
        # Multi-pair none / fixed systems still work as before.
        multi = ConstitutiveMemorySystem("A", _cells(), [(0, 1), (2, 3)], k0=4.0, orders=ORDERS)
        multi.set_gaussian_state(np.ones(4), 0.1 * np.eye(8))
        self.assertEqual(multi.constitutive_force(multi.z, multi.R).shape, (2,))
        with self.assertRaisesRegex(ValueError, "exactly one"):
            nm.stationary_coactivity(multi, 0.1, pn)

    def test_stationary_reference_is_the_engine_lyapunov_solution(self) -> None:
        s0 = _sys()
        H = _H(s0)
        rng = np.random.default_rng(3)
        Mr = rng.normal(size=(8, 8))
        for pn in (ProcessNoise.distributed(0.3), ProcessNoise.from_real_diffusion(0.05 * Mr @ Mr.T)):
            s = _sys(noise_reference=pn, reference_H=H)
            for z in (-1.0, 0.3, 1.2):
                C = s.stationary_noise_covariance(np.array([z]))
                P = s.stationary_covariance(H, process_noise=pn, K_loss=s.generator(np.array([z])))
                # Non-circular real noise too: C decouples from Z because the drift is complex-linear.
                self.assertLess(float(np.linalg.norm(C - complex_covariance(P))), 1e-11)
                q = s.reference_coactivity(np.array([z]))[0]
                self.assertAlmostEqual(q, 0.5 * float(np.real(np.trace(s.templates[0] @ C))), places=12)

    def test_centered_potential_is_the_common_potential(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.4)
        s = _sys(noise_reference=pn, reference_H=H, z0=-0.35)
        rng = np.random.default_rng(5)
        s.set_gaussian_state(rng.normal(size=4) + 1j * rng.normal(size=4), 0.2 * np.eye(8))
        h = 1e-5
        for z in (-1.3, -0.35, 0.4, 1.1):
            s.z = np.array([z + h]); fp = s.potential()
            s.z = np.array([z - h]); fm = s.potential()
            s.z = np.array([z])
            self.assertAlmostEqual(-(fp - fm) / (2 * h), float(s.constitutive_force(s.z, s.R)[0]), places=7)
            # Psi' = g' q_bg, Psi(-1) = 0.
            s.z = np.array([z + h]); pp = s.reference_potential()
            s.z = np.array([z - h]); pm = s.reference_potential()
            s.z = np.array([z])
            self.assertAlmostEqual((pp - pm) / (2 * h),
                                   float(g_prime(s.z, s.alpha)[0] * s.reference_coactivity()[0]), places=7)
        self.assertAlmostEqual(s.reference_potential(np.array([-1.0])), 0.0, places=14)
        # The field response is untouched by the reference: same R, same activations, same readout.
        s.z = np.array([-0.35])
        plain = _sys(z0=-0.35)
        plain.set_gaussian_state(s.mean, s.P_cl)
        self.assertLess(float(np.linalg.norm(plain.generator() - s.generator())), 1e-15)
        self.assertAlmostEqual(plain.predict_classical_port_reading(plain.native_port(1), 0.1)["y_pred"],
                               s.predict_classical_port_reading(s.native_port(1), 0.1)["y_pred"], places=14)

    def test_naive_covariance_subtraction_is_a_constant(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.4)
        s = _sys(noise_reference=pn, reference_H=H)
        trD = float(np.real(np.trace(complex_covariance(s.resolve_process_diffusion(pn)))))
        for z in (-1.2, 0.0, 0.9):
            C = s.stationary_noise_covariance(np.array([z]))
            self.assertAlmostEqual(float(np.real(np.trace(C @ s.generator(np.array([z]))))), 0.5 * trD, places=12)
        rng = np.random.default_rng(9)
        s.set_gaussian_state(rng.normal(size=4), 0.1 * np.eye(8))

        def naive(z: float) -> float:
            zz = np.array([z])
            return float(0.5 * np.real(np.trace((s.R - s.stationary_noise_covariance(zz)) @ s.generator(zz)))
                         + well(zz)[0])

        z, h = 0.2, 1e-5
        naive_force = -(naive(z + h) - naive(z - h)) / (2 * h)
        uncentered = float(-well_prime(np.array([z]))[0] + g_prime(np.array([z]), s.alpha)[0] * s.coactivity()[0])
        centered = float(s.constitutive_force(np.array([z]), s.R)[0])
        self.assertAlmostEqual(naive_force, uncentered, places=7)
        self.assertGreater(abs(naive_force - centered), 1e-3)

    def test_stationary_centering_holds_both_wells_fixed_background_shifts_the_right_one(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.5)
        for z0 in (-1.0, 1.0):
            s = _sys(noise_reference=pn, reference_H=H, z0=z0)
            s.reprepare_field(np.zeros(4), s.stationary_covariance(H, process_noise=pn,
                                                                    K_loss=s.generator()), "stationary law")
            s.evolve_for(4.0, 0.05, H=H, process_noise=pn)
            self.assertLess(abs(float(s.z[0]) - z0), 1e-9)
            self.assertEqual(s.reference_mismatch_steps, 0)
        f = _fixed_at_minus_one(pn, H)
        f.z = np.array([1.0])
        f.set_gaussian_state(np.zeros(4), f.stationary_covariance(H, process_noise=pn, K_loss=f.generator()))
        f.evolve_for(4.0, 0.05, H=H, process_noise=pn)
        self.assertGreater(float(f.z[0]), 1.0 + 1e-3)

    def test_reprepare_transfer_and_mismatch_accounting(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.3)
        s = _sys(noise_reference=pn, reference_H=H, z0=0.7)
        rec = s.reprepare_field(np.zeros(4), 0.1 * np.eye(8), "declared re-preparation")
        self.assertEqual(rec["label"], "declared re-preparation")
        self.assertAlmostEqual(float(s.z[0]), 0.7)
        with self.assertRaisesRegex(ValueError, "label"):
            s.reprepare_field(np.zeros(4), np.zeros((8, 8)), " ")
        s.evolve_for(0.2, 0.05, H=None, process_noise=pn)  # H differs from the declared reference
        self.assertEqual(s.reference_mismatch_steps, 4)
        s.evolve_for(0.2, 0.05, H=H, process_noise=pn)
        self.assertEqual(s.reference_mismatch_steps, 4)
        reordered = [_cells()[k] for k in (3, 1, 2, 0)]
        t, _ = s.refine_cells(reordered, new_weights=[1.0] * 4)
        self.assertEqual(t.centering, "stationary_noise")
        self.assertEqual(len(t.interventions), 1)
        self.assertEqual(t.noise_reference.source_kind, "distributed_innovation_prior")
        # A permutation of the same cells is an exact identification: q_bg is unchanged.
        self.assertAlmostEqual(t.reference_coactivity()[0], s.reference_coactivity()[0], places=8)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ReferenceAnalysisTests(unittest.TestCase):
    def test_coactivity_slope_identity_with_noncommuting_H(self) -> None:
        s = _sys()
        H = _H(s)
        self.assertGreater(float(np.linalg.norm(H @ s.templates[0] - s.templates[0] @ H)), 0.1)
        rng = np.random.default_rng(11)
        Mr = rng.normal(size=(8, 8))
        for pn in (ProcessNoise.distributed(0.5), ProcessNoise.from_real_diffusion(0.05 * Mr @ Mr.T)):
            for g in (-0.75, -0.2, 0.3, 0.75):
                sl = nm.coactivity_slope(s, g, pn, H)
                h = 1e-5
                fd = (nm.stationary_coactivity(s, g + h, pn, H) - nm.stationary_coactivity(s, g - h, pn, H)) / (2 * h)
                self.assertAlmostEqual(sl["slope"], fd, places=8)
                self.assertGreaterEqual(sl["noise_term"], 0.0)
                self.assertGreaterEqual(sl["covariance_term"], 0.0)
                self.assertLessEqual(sl["slope"], sl["slope_bound"] + 1e-12)

    def test_two_phase_port_readings_acquire_stationary_coactivity(self) -> None:
        """Three two-phase port laws acquire q; one reading does not. Fresh copies, not a second tap.

        q = Re(b_e^H C b_f) for the declared template. On a zero-mean stationary preparation that
        equals a combination of b^H C b at b_e, b_f, and their normalized sum. Each intensity is
        the average of the two quadrature state-variances. One phase misses it when Z splits them.
        """
        s = _sys()
        H = _H(s)
        rng = np.random.default_rng(11)
        drawn = rng.normal(size=(8, 8))
        pn = ProcessNoise.from_real_diffusion(0.05 * drawn @ drawn.T)
        z = 0.4
        g = float(g_coupling(np.array([z]), s.alpha)[0])
        P = s.stationary_covariance(H, process_noise=pn, K_loss=s.generator(np.array([z])))
        s.set_gaussian_state(np.zeros(s.dim, dtype=complex), P)
        be, bf = s.ports[0]
        n_plus = float(np.linalg.norm(be + bf))
        u_plus = (be + bf) / n_plus
        C = complex_covariance(s.P_cl)
        q = nm.stationary_coactivity(s, g, pn, H)
        self.assertAlmostEqual(q, float(np.real(np.vdot(be, C @ bf))), places=12)
        self.assertGreater(float(np.linalg.norm(anomalous_covariance(s.P_cl))), 1e-3)
        self.assertGreater(float(np.linalg.norm(H @ s.templates[0] - s.templates[0] @ H)), 0.1)

        obs = 0.05

        def intensity(direction: np.ndarray) -> float:
            return float(np.real(np.vdot(direction, C @ direction)))

        def homodyne_state(direction: np.ndarray, phase: float, zeta: float = 0.0) -> float:
            pred = s.predict_port_reading(direction, zeta=zeta, phase=phase, obs_var=obs)
            return pred["predictive_var"] - 0.5 - obs

        def homodyne_intensity(direction: np.ndarray, zeta: float = 0.0) -> float:
            return 0.5 * (homodyne_state(direction, 0.0, zeta) + homodyne_state(direction, 0.5 * math.pi, zeta)) / (1.0 - zeta)

        def classical_intensity(direction: np.ndarray) -> float:
            acc = 0.0
            for phase in (0.0, 0.5 * math.pi):
                pred = s.predict_classical_port_reading(direction, obs, phase=phase, scale=math.sqrt(2.0))
                acc += pred["predictive_var"] - obs
            return 0.5 * acc

        def q_from(intensities) -> float:
            return (n_plus ** 2 * intensities(u_plus) - intensities(be) - intensities(bf)) / 2.0

        self.assertAlmostEqual(q_from(homodyne_intensity), q, places=12)
        self.assertAlmostEqual(q_from(classical_intensity), q, places=12)
        self.assertAlmostEqual(homodyne_intensity(be, zeta=0.3), intensity(be), places=12)
        # One phase is not the intensity, and one port's intensity is not q.
        self.assertGreater(abs(homodyne_state(be, 0.0) - intensity(be)), 1e-3)
        self.assertGreater(abs(intensity(be) - q), 1e-3)
        self.assertAlmostEqual(s.port_intensity(be, zeta=0.0), intensity(be), places=12)
        self.assertGreater(abs(s.port_intensity(be, zeta=0.0) - q), 1e-3)

        before = s.P_cl.copy()
        tap = s.passive_port_observe(be, y_obs=0.0, zeta=0.0, obs_var=obs, phase=0.0)
        self.assertGreater(tap["delta_P_norm"], 1e-6)
        self.assertGreater(float(np.linalg.norm(s.P_cl - before)), 1e-6)
        s.set_gaussian_state(np.zeros(s.dim, dtype=complex), P)

        def predictive(kind: str, direction: np.ndarray, phase: float) -> float:
            if kind == "homodyne":
                return s.predict_port_reading(direction, zeta=0.0, phase=phase, obs_var=obs)["predictive_var"]
            return s.predict_classical_port_reading(
                direction, obs, phase=phase, scale=math.sqrt(2.0))["predictive_var"]

        def var_q(kind: str, n_shots: int) -> float:
            total = 0.0
            for direction, weight in ((u_plus, n_plus ** 4), (be, 1.0), (bf, 1.0)):
                moments = []
                for phase in (0.0, 0.5 * math.pi):
                    sig2 = predictive(kind, direction, phase)
                    moments.append(2.0 * sig2 ** 2 / n_shots)
                total += weight * 0.25 * (moments[0] + moments[1])
            return total / 4.0

        slope = nm.coactivity_slope(s, g, pn, H)["slope"]
        self.assertGreater(slope, 0.0)
        # A small exact shift of q moves g by about that shift over q'.
        delta = math.sqrt(var_q("homodyne", 100_000))
        g_hi = brentq(lambda gv: nm.stationary_coactivity(s, float(gv), pn, H) - (q + delta), -1.2, 1.2)
        self.assertAlmostEqual((g_hi - g) / (delta / slope), 1.0, delta=0.05)

        # Finite samples of the homodyne law. Variance of the second moment is 2 (sigma^2)^2 / N.
        n_shots = 800
        n_trials = 40
        draw = np.random.default_rng(7)
        estimates = []
        directions = (("e", be), ("f", bf), ("+", u_plus))
        phases = (0.0, 0.5 * math.pi)
        laws = {
            (name, phase): predictive("homodyne", direction, phase)
            for name, direction in directions for phase in phases
        }
        for _ in range(n_trials):
            got = {}
            for name, _direction in directions:
                acc = []
                for phase in phases:
                    y = draw.normal(0.0, math.sqrt(laws[(name, phase)]), size=n_shots)
                    acc.append(float(np.mean(y * y) - 0.5 - obs))
                got[name] = 0.5 * (acc[0] + acc[1])
            estimates.append((n_plus ** 2 * got["+"] - got["e"] - got["f"]) / 2.0)
        estimates = np.asarray(estimates)
        sigma = math.sqrt(var_q("homodyne", n_shots))
        self.assertLess(abs(float(estimates.mean()) - q), 4.0 * sigma / math.sqrt(n_trials))
        self.assertAlmostEqual(float(estimates.std(ddof=1)) / sigma, 1.0, delta=0.35)

        def shots_for(kind: str, sigma_g: float) -> int:
            per_series = math.ceil(var_q(kind, 1) / (sigma_g * slope) ** 2)
            return 6 * per_series

        homodyne_shots = shots_for("homodyne", 0.05)
        classical_shots = shots_for("classical", 0.05)
        # Vacuum floor 1/2 sits above the stationary intensities (~0.07 and ~0.11).
        # These bands are the counts quoted in stationary-identifiability-and-loop-sign.md §8.
        self.assertGreater(homodyne_shots, 400_000)
        self.assertLess(homodyne_shots, 500_000)
        self.assertGreater(classical_shots, 20_000)
        self.assertLess(classical_shots, 30_000)
        self.assertLess(classical_shots, homodyne_shots / 5)

    def test_integrated_coactivity_covariance_formula(self) -> None:
        # Gamma = 2 int_0^inf Cov(Q_t, Q_0) dt = 2 Tr(P D P C) = 2 Tr(P C B C), A^H P + P A = B (circular noise).
        s = _sys()
        H = _H(s)
        U = s._U_act
        D = U.conj().T @ complex_covariance(s.resolve_process_diffusion(ProcessNoise.distributed(0.5))) @ U
        T = U.conj().T @ s.templates[0] @ U
        A = (s.k0 * np.eye(4) - 0.3 * T) + 1j * (U.conj().T @ H @ U)
        C = solve_continuous_lyapunov(-A, -D)
        B = 0.5 * T
        P = solve_continuous_lyapunov(A.conj().T, B)
        X = solve_continuous_lyapunov(-A, -(C @ B @ C))
        exact = 2.0 * float(np.real(np.trace(B @ X)))
        self.assertAlmostEqual(exact, 2.0 * float(np.real(np.trace(P @ D @ P @ C))), places=12)
        self.assertAlmostEqual(exact, 2.0 * float(np.real(np.trace(P @ C @ B @ C))), places=12)
        ts = np.linspace(0.0, 25.0, 2501)
        vals = [float(np.real(np.trace(B @ expm(-A * t) @ C @ B @ C @ expm(-A.conj().T * t)))) for t in ts]
        self.assertAlmostEqual(2.0 * float(np.trapezoid(vals, ts)), exact, places=5)

    def test_fixed_reference_biases_right_and_can_destabilize_the_left_state(self) -> None:
        s0 = _sys()
        H = _H(s0)
        for q in (0.05, 100.0):
            pn = ProcessNoise.distributed(q)
            f = _fixed_at_minus_one(pn, H)
            st = _sys(noise_reference=pn, reference_H=H)
            for z in np.linspace(-0.95, 1.5, 12):
                h_fixed = nm.frozen_averaged_drift(f, float(z), pn, H) + float(well_prime(np.array([z]))[0])
                self.assertGreaterEqual(h_fixed, -1e-14)  # h(z) >= 0 for z > -1
                self.assertAlmostEqual(nm.frozen_averaged_drift(st, float(z), pn, H),
                                       float(-well_prime(np.array([z]))[0]), places=12)
            lin_f = nm.moment_model_linearization(f, -1.0, pn, H)
            lin_s = nm.moment_model_linearization(st, -1.0, pn, H)
            self.assertAlmostEqual(lin_f["fixed_point_residual_force"], 0.0, places=12)
            self.assertAlmostEqual(lin_s["adiabatic_slope"], -2.0, places=10)
            # Numerical observation for this native fixture only; not a theorem (see the counterexample test).
            self.assertLess(lin_s["max_real_part"], 0.0)
            g_m = float(g_coupling(np.array([-1.0]), 1.0)[0])
            predicted = -2.0 + float(g_prime(np.array([-1.0]), 1.0)[0]) ** 2 * nm.coactivity_slope(f, g_m, pn, H)["slope"]
            self.assertAlmostEqual(lin_f["adiabatic_slope"], predicted, places=10)
            # Schur complement: a positive frozen slope forces an unstable eigenvalue of the full moment model.
            self.assertEqual(lin_f["adiabatic_slope"] > 0.0, lin_f["max_real_part"] > 0.0)
            self.assertGreater(nm.frozen_averaged_drift(f, 1.0, pn, H), 0.0)
        self.assertGreater(lin_f["adiabatic_slope"], 0.0)  # q = 100: the declared left state is unstable


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class CertificateTests(unittest.TestCase):
    def test_constants(self) -> None:
        self.assertAlmostEqual(nm.H_STAR, 0.5627071537, places=9)
        self.assertAlmostEqual(nm.X_STAR, 0.6909609872, places=8)
        for x in np.linspace(0.01, 0.99, 50):
            self.assertLessEqual(nm.restoring_profile(float(x)), nm.H_STAR + 1e-15)

    def test_excursion_bound_reproduces_and_improves_the_attachment_formula(self) -> None:
        s = _sys()
        pn = ProcessNoise.distributed(0.02)
        D_r = s.resolve_process_diffusion(pn)
        d = float(np.linalg.eigvalsh(D_r).max())
        r_D = 0.5 * float(np.trace(D_r)) / d
        L, Th = 0.9, 20.0
        res = nm.field_excursion_bound(L, Th, s.kappa, D_r, nm.FieldPreparation.vacuum(4))
        attach = min(1.0, (1.0 + s.kappa * Th * math.exp(r_D - 1.0)) * math.exp(-s.kappa * L / d))
        self.assertAlmostEqual(res["bound_at_kappa_over_d"], attach, places=12)
        self.assertLessEqual(res["bound"], attach + 1e-15)
        # Stationary frozen initial law: M0(kappa/d) <= 2^{r_D}.
        P = s.stationary_covariance(_H(s), process_noise=pn, K_loss=s.generator(np.array([-1.0])))
        M0 = nm._initial_exponential_moment(nm.FieldPreparation(np.zeros(4, complex), P, "st"), s.kappa / d)
        self.assertLessEqual(M0, 2.0 ** r_D)
        # Gaussian exponential moment against Monte Carlo.
        prep = nm.FieldPreparation(np.array([0.3, -0.2j, 0.1, 0.0]), P, "shifted")
        rng = np.random.default_rng(1)
        draws = [nm.sample_preparation(s, prep, rng) for _ in range(20000)]
        mc = float(np.mean([math.exp(2.0 * float(np.real(np.vdot(a, a)))) for a in draws]))
        self.assertAlmostEqual(nm._initial_exponential_moment(prep, 2.0) / mc, 1.0, delta=0.03)
        # No noise: ||alpha||^2 is nonincreasing, so a known field below the level is certain to stay below.
        zero = np.zeros_like(D_r)
        self.assertEqual(nm.field_excursion_bound(L, Th, s.kappa, zero, nm.FieldPreparation.vacuum(4))["bound"], 0.0)
        big = nm.FieldPreparation.deterministic(np.array([1.0, 0.0, 0.0, 0.0]))
        self.assertEqual(nm.field_excursion_bound(L, Th, s.kappa, zero, big)["bound"], 1.0)

    def test_threshold_is_a_necessary_condition_on_the_engine_force(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.04)
        rng = np.random.default_rng(4)
        for s in (_fixed_at_minus_one(pn, H), _sys(noise_reference=pn, reference_H=H)):
            prep = nm.FieldPreparation.vacuum(4)
            cert = nm.retention_certificate(s, 20.0, preparation=prep, process_noise=pn, H=H)
            for dcert, zc, sign in ((cert.write, -cert.write.crossing_x, 1.0), (cert.erase, cert.erase.crossing_x, -1.0)):
                for _ in range(200):
                    a = rng.normal(size=4) + 1j * rng.normal(size=4)
                    a = s.Pi @ a
                    a *= math.sqrt(0.999 * dcert.threshold) / float(np.linalg.norm(a))
                    f = float(s.constitutive_force(np.array([zc]), np.outer(a, a.conj()))[0])
                    self.assertLess(sign * f, 0.0)  # below threshold the crossing velocity has the wrong sign

    def test_state_dependent_reference_gets_its_own_thresholds(self) -> None:
        s0 = _sys()
        H = _H(s0)
        pn = ProcessNoise.distributed(0.3)
        st = _sys(noise_reference=pn, reference_H=H)
        f = _fixed_at_minus_one(pn, H)
        prep = nm.FieldPreparation.vacuum(4)
        cs = nm.retention_certificate(st, 20.0, preparation=prep, process_noise=pn, H=H)
        cf = nm.retention_certificate(f, 20.0, preparation=prep, process_noise=pn, H=H)
        x = cs.erase.crossing_x
        self.assertAlmostEqual(cs.erase.reference_at_crossing, st.reference_coactivity(np.array([x]))[0], places=12)
        self.assertAlmostEqual(cf.erase.reference_at_crossing, f.coactivity(f.R_bg)[0], places=12)
        self.assertGreater(abs(cs.erase.reference_at_crossing - cf.erase.reference_at_crossing), 1e-3)
        self.assertNotAlmostEqual(cs.erase.threshold, cf.erase.threshold, places=3)

    def test_certificate_edge_cases(self) -> None:
        s0 = _sys()
        H = _H(s0)
        vac = nm.FieldPreparation.vacuum(4)
        # Zero noise from a known vacuum: alpha stays 0 (accessible dimension 0), nothing can switch.
        c0 = nm.retention_certificate(_sys(), 50.0, preparation=vac, process_noise=None, H=H)
        self.assertEqual((c0.accessible_dim, c0.write.status, c0.write.probability_bound),
                         (0, "deterministic_no_switch", 0.0))
        # Zero noise from a known small field: ||alpha||^2 is nonincreasing, so the bound is exact.
        small = nm.FieldPreparation.deterministic(0.3 * _sys().native_port(0))
        c1 = nm.retention_certificate(_sys(), 50.0, preparation=small, process_noise=None, H=H)
        self.assertEqual((c1.write.status, c1.write.probability_bound), ("exact", 0.0))
        large = nm.FieldPreparation.deterministic(3.0 * _sys().native_port(0))
        c2 = nm.retention_certificate(_sys(), 50.0, preparation=large, process_noise=None, H=H)
        self.assertEqual((c2.write.status, c2.write.probability_bound), ("uninformative", 1.0))
        # Zero coupling: z' = z - z^3 never crosses 0.
        cz = nm.retention_certificate(_sys(alpha=0.0), 50.0, preparation=vac,
                                      process_noise=ProcessNoise.distributed(5.0), H=H)
        self.assertEqual(cz.erase.status, "pathwise_impossible")
        # Strong noise: the certificate exists but says nothing.
        cu = nm.retention_certificate(_sys(), 20.0, preparation=vac, process_noise=ProcessNoise.distributed(0.3), H=H)
        self.assertEqual(cu.write.status, "uninformative")
        self.assertFalse(cu.write.informative)
        self.assertEqual(cu.write.probability_bound, 1.0)
        # Weak noise: informative.
        cw = nm.retention_certificate(_sys(), 20.0, preparation=vac, process_noise=ProcessNoise.distributed(0.01), H=H)
        self.assertTrue(cw.write.informative and cw.erase.informative)
        self.assertLess(cw.write.probability_bound, 1e-10)
        # No declared initial law (e.g. right after a write with only a mean reset).
        cn = nm.retention_certificate(_sys(), 20.0, preparation=None, process_noise=ProcessNoise.distributed(0.01), H=H)
        self.assertEqual(cn.erase.status, "initial_moment_unavailable")
        # Stationary centering at large noise: the erase numerator rho(x)/a - q_bg(x) is nonpositive.
        big = ProcessNoise.distributed(3.0)
        cb = nm.retention_certificate(_sys(noise_reference=big, reference_H=H), 20.0, preparation=vac,
                                      process_noise=big, H=H)
        self.assertEqual(cb.erase.status, "uninformative")
        self.assertIsNone(cb.erase.threshold)

    def test_singular_native_source_makes_erasure_pathwise_impossible_without_H(self) -> None:
        s = _sys()
        be, bf = s.ports[0]
        src = ProcessNoise.from_sources((be + bf)[:, None], [0.02])
        vac = nm.FieldPreparation.vacuum(4)
        c = nm.retention_certificate(s, 20.0, preparation=vac, process_noise=src, H=None)
        self.assertEqual(c.accessible_dim, 1)
        self.assertEqual(c.erase.status, "pathwise_impossible")
        self.assertNotEqual(c.write.status, "pathwise_impossible")
        cH = nm.retention_certificate(s, 20.0, preparation=vac, process_noise=src, H=_H(s))
        self.assertEqual(cH.accessible_dim, 4)
        self.assertEqual(cH.erase.status, "bounded")
        # The invariance is real on sample paths: from +1, z never goes below 1 (Q~ >= 0 on the accessible line).
        src = ProcessNoise.from_sources((be + bf)[:, None], [2.0])  # strong: writes possible, erasure still not
        rng = np.random.default_rng(2)
        for _ in range(3):
            p = nm.MicroscopicMemoryPath(s, np.zeros(4), 1.0, rng)
            p.evolve_for(5.0, 0.02, H=None, process_noise=src)
            self.assertGreaterEqual(p.z_min, 1.0 - 1e-9)
            v = (be + bf) / np.linalg.norm(be + bf)
            self.assertLess(float(np.linalg.norm(p.alpha - v * np.vdot(v, p.alpha))), 1e-7 * max(1.0, p.energy))  # roundoff only


def _fixture():
    """The reviewer's 2 x 2 fixture: not native ports; explicit b_e, b_f, H, D."""
    g0 = 0.257
    be = np.array([1.0, 0.0])
    bf = np.array([g0, math.sqrt(1.0 - g0 * g0)])
    T = np.outer(be, bf) + np.outer(bf, be)
    D = 1.0e4 * (np.outer(be, be) + np.outer(bf, bf))
    return dict(k0=1.0, T=T, H=np.diag([0.0, 5.0]), D=D, alpha=0.5, g0=g0)


def _fd_moment_jacobian(k0, T, H, D, alpha, z0, centering, q_ref_fixed=0.0):
    """Independent central-difference Jacobian of the nonlinear moment ODE in Hermitian coordinates."""
    r = T.shape[0]
    basis = nm._hermitian_basis(r)

    def stationary(z):
        A = k0 * np.eye(r) - alpha * math.tanh(z) * T + 1j * H
        C = solve_continuous_lyapunov(-A, -D.astype(complex))
        return A, 0.5 * (C + C.conj().T)

    def rhs(x):
        z = x[0]
        C = sum(c * E for c, E in zip(x[1:], basis))
        A, Cz = stationary(z)
        q = 0.5 * float(np.real(np.trace(T @ C)))
        ref = {"none": 0.0, "fixed_background": q_ref_fixed,
               "stationary_noise": 0.5 * float(np.real(np.trace(T @ Cz)))}[centering]
        zdot = -(z ** 3 - z) + alpha / math.cosh(z) ** 2 * (q - ref)
        Cdot = -(A @ C + C @ A.conj().T) + D
        return np.concatenate([[zdot], [float(np.real(np.trace(E.conj().T @ Cdot))) for E in basis]])

    _, C0 = stationary(z0)
    x0 = np.concatenate([[z0], [float(np.real(np.trace(E.conj().T @ C0))) for E in basis]])
    n = x0.size
    J = np.zeros((n, n))
    for k in range(n):
        h = 1e-6 * max(1.0, abs(x0[k]))
        e = np.zeros(n); e[k] = h
        J[:, k] = (rhs(x0 + e) - rhs(x0 - e)) / (2.0 * h)
    return J, rhs(x0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class MomentJacobianTests(unittest.TestCase):
    def test_stationary_centering_counterexample_is_unstable(self) -> None:
        fx = _fixture()
        kappa = fx["k0"] - fx["alpha"] * (1.0 + fx["g0"])
        self.assertAlmostEqual(kappa, 0.3715, places=12)
        lin = nm.coupled_moment_jacobian(fx["k0"], fx["T"], fx["H"], fx["D"], fx["alpha"], -1.0, "stationary_noise")
        self.assertLess(abs(lin["fixed_point_residual_force"]), 1e-9)  # exact equilibrium
        self.assertAlmostEqual(lin["adiabatic_slope"], -2.0, places=8)  # F'(z*) = -U''(z*): exact, but not enough
        expected = np.array([-55.65950, 0.92870 + 1.70521j, 0.92870 - 1.70521j, -0.66793, -1.99797])
        got = np.asarray(lin["eigenvalues"])
        for ev in expected:
            self.assertLess(float(np.min(np.abs(got - ev))), 2e-5)
        self.assertGreater(lin["max_real_part"], 0.9)
        self.assertFalse(lin["sufficient_stability_criterion"])
        J_fd, res = _fd_moment_jacobian(fx["k0"], fx["T"], fx["H"], fx["D"], fx["alpha"], -1.0, "stationary_noise")
        self.assertLess(float(np.max(np.abs(res))), 1e-7 * 1e4)  # the stationary point is an equilibrium
        self.assertLess(float(np.linalg.norm(J_fd - lin["jacobian"])) / float(np.linalg.norm(lin["jacobian"])), 1e-6)
        # -L is Hurwitz (spec(L) has real parts >= 2 lambda_min(K)); the instability comes from the coupling.
        C_block = lin["jacobian"][1:, 1:]
        self.assertLessEqual(float(np.max(np.real(np.linalg.eigvals(C_block)))), -2.0 * lin["lambda_min_K"] + 1e-9)

    def test_sufficient_criterion_implies_hurwitz(self) -> None:
        rng = np.random.default_rng(17)
        held = 0
        for _ in range(60):
            fx = _fixture()
            c = rng.uniform(-0.9, 0.9)
            bf = np.array([c, math.sqrt(1.0 - c * c)])
            T = np.outer([1.0, 0.0], bf) + np.outer(bf, [1.0, 0.0])
            M = rng.normal(size=(2, 2))
            D = 10.0 ** rng.uniform(-2, 3) * (M @ M.T + 0.1 * np.eye(2))
            H = np.diag([0.0, rng.uniform(0.0, 8.0)])
            alpha = rng.uniform(0.1, 0.9) * fx["k0"] / (1.0 + abs(c))
            for z0, cen in ((-1.0, "stationary_noise"), (1.0, "stationary_noise"), (-1.0, "fixed_background")):
                q_fix = 0.0
                if cen == "fixed_background":
                    A = fx["k0"] * np.eye(2) - alpha * math.tanh(z0) * T + 1j * H
                    q_fix = 0.5 * float(np.real(np.trace(T @ solve_continuous_lyapunov(-A, -D.astype(complex)))))
                lin = nm.coupled_moment_jacobian(fx["k0"], T, H, D, alpha, z0, cen, q_fix)
                self.assertLess(abs(lin["fixed_point_residual_force"]), 1e-8 * max(1.0, float(np.abs(D).max())))
                if lin["sufficient_stability_criterion"]:
                    held += 1
                    self.assertLess(lin["max_real_part"], 0.0)
                if lin["adiabatic_slope"] > 0.0:
                    self.assertGreater(lin["max_real_part"], 0.0)  # Schur: real positive eigenvalue
        self.assertGreater(held, 20)

    def test_native_criterion_holds_at_weak_noise_and_can_be_inconclusive_at_strong_noise(self) -> None:
        s0 = _sys()
        H = _H(s0)
        for q, z0, holds in ((0.04, -1.0, True), (0.04, 1.0, True), (100.0, -1.0, True), (100.0, 1.0, False)):
            pn = ProcessNoise.distributed(q)
            lin = nm.moment_model_linearization(_sys(noise_reference=pn, reference_H=H), z0, pn, H)
            self.assertEqual(lin["sufficient_stability_criterion"], holds)
            self.assertLess(abs(lin["fixed_point_residual_force"]), 1e-9 * max(1.0, q))
            # Numerical observation for this native fixture (including where the criterion is silent).
            self.assertLess(lin["max_real_part"], 0.0)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ReferenceOnlyForceTests(unittest.TestCase):
    def test_reference_alone_can_erase_with_zero_field_and_zero_noise(self) -> None:
        probe = ConstitutiveMemorySystem("A", _cells(), [(0, 1)], k0=K0, alpha=0.5, orders=ORDERS)
        be, bf = probe.ports[0]
        v = be + bf
        gam = probe.gammas[0]
        R_bg = (2.0 / (1.0 + gam) ** 2) * np.outer(v, v.conj())  # Re(b_e^H R_bg b_f) = 2
        s = ConstitutiveMemorySystem("A", _cells(), [(0, 1)], k0=K0, alpha=0.5, R_bg=R_bg, orders=ORDERS)
        self.assertAlmostEqual(s.reference_coactivity()[0], 2.0, places=12)
        for z in (1.0, 0.5, 0.1):
            f = float(s.constitutive_force(np.array([z]), np.zeros((4, 4)))[0])
            self.assertAlmostEqual(f, z - z ** 3 - 1.0 / math.cosh(z) ** 2, places=12)
        vac = nm.FieldPreparation.vacuum(4)
        cert = nm.retention_certificate(s, 20.0, preparation=vac, process_noise=None, H=None)
        self.assertEqual(cert.accessible_dim, 0)
        self.assertEqual((cert.erase.status, cert.erase.probability_bound), ("deterministic_switch", 1.0))
        self.assertEqual((cert.write.status, cert.write.probability_bound), ("deterministic_no_switch", 0.0))
        # The engine agrees: with alpha = 0 and no noise, z crosses 0 from +1.
        s.z = np.array([1.0])
        s.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        s.evolve_for(20.0, 0.02)
        self.assertLess(float(s.z[0]), 0.0)
        # Short horizon: the deterministic crossing has not happened yet.
        short = nm.retention_certificate(s, 0.05, preparation=vac, process_noise=None, H=None)
        self.assertEqual(short.erase.status, "deterministic_no_switch")

    def test_mismatched_stationary_reference_acts_without_field(self) -> None:
        # Reference declared for q = 3 but the run has no noise: q_bg(z) still forces z.
        s0 = _sys()
        s = _sys(noise_reference=ProcessNoise.distributed(3.0), reference_H=_H(s0))
        cert = nm.retention_certificate(s, 20.0, preparation=nm.FieldPreparation.vacuum(4), process_noise=None,
                                        H=_H(s0))
        self.assertIn(cert.erase.status, ("deterministic_switch", "deterministic_no_switch"))
        z = 0.5
        f = float(s.constitutive_force(np.array([z]), np.zeros((4, 4)))[0])
        self.assertAlmostEqual(f, z - z ** 3 - float(g_prime(np.array([z]), 1.0)[0] * s.reference_coactivity(np.array([z]))[0]),
                               places=12)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ModelSemanticsTests(unittest.TestCase):
    def test_sample_path_equals_engine_without_noise(self) -> None:
        s_eng = _sys()
        s_eng.set_gaussian_state(np.zeros(4), np.zeros((8, 8)))
        H = _H(s_eng)
        p = nm.MicroscopicMemoryPath(_sys(), np.zeros(4), -1.0, np.random.default_rng(0))
        s_eng.evolve_for(3.0, 0.02, H=H, clamp=np.array([[1.2, 1.2]], dtype=complex))
        p.evolve_for(3.0, 0.02, H=H, clamp=np.array([1.2, 1.2], dtype=complex))
        s_eng.evolve_for(2.0, 0.02, H=H)
        p.evolve_for(2.0, 0.02, H=H)
        self.assertAlmostEqual(float(s_eng.z[0]), float(p.z[0]), places=10)
        self.assertLess(float(np.linalg.norm(s_eng.mean - p.alpha)), 1e-10)

    def test_engine_moment_model_is_an_observation_adapted_controller(self) -> None:
        # Model C: after a classical reading, z depends on the value read; the covariance does not.
        H = _H(_sys())
        pn = ProcessNoise.distributed(0.3)
        ends = []
        for y_f in (2.0, -2.0):  # in-phase vs opposed readings at the two ports of the pair
            s = _sys(z0=-0.5)
            s.set_gaussian_state(np.zeros(4), s.stationary_covariance(H, process_noise=pn, K_loss=s.generator()))
            s.classical_port_observe(s.native_port(0), 2.0, obs_var=0.05)
            s.classical_port_observe(s.native_port(1), y_f, obs_var=0.05)
            P_after = s.P_cl.copy()
            s.evolve_for(1.0, 0.05, H=H, process_noise=pn)
            ends.append((float(s.z[0]), P_after))
        self.assertGreater(ends[0][0] - ends[1][0], 1e-3)  # in-phase readings push z up more
        self.assertLess(float(np.linalg.norm(ends[0][1] - ends[1][1])), 1e-14)  # covariance ignores the values

    def test_model_c_is_random_across_observation_records(self) -> None:
        # Model B: no readings, z is the same for every seed. Model C: readings drawn from their predictive law
        # make z differ across records, so C can switch with record-dependent probability.
        H = _H(_sys())
        pn = ProcessNoise.distributed(0.3)
        zb, zc = [], []
        for seed in range(6):
            for store, readings in ((zb, False), (zc, True)):
                s = _sys(z0=-0.2)
                s.set_gaussian_state(np.zeros(4), s.stationary_covariance(H, process_noise=pn, K_loss=s.generator()))
                rng = np.random.default_rng(seed)
                for _ in range(4):
                    if readings:
                        s.read_shot(0, 0.0, 0.2, 0.0, 0.05, obs_var=0.01, H=H, rng=rng, process_noise=pn,
                                    observation_mode="classical")
                    else:
                        s.evolve_for(0.2, 0.05, H=H, process_noise=pn)
                store.append(float(s.z[0]))
        self.assertLess(float(np.ptp(zb)), 1e-14)
        self.assertGreater(float(np.ptp(zc)), 1e-4)

    def test_model_a_noise_shifts_mean_force_by_the_covariance(self) -> None:
        # E[alpha^H B alpha] = q(m m^H + C): averaging the model-A force over the field law at fixed z gives the
        # engine force exactly; the closure gap is the correlation of z with alpha, not the R identity.
        s = _sys(noise_reference=ProcessNoise.distributed(0.2), reference_H=_H(_sys()), z0=0.3)
        rng = np.random.default_rng(8)
        s.set_gaussian_state(np.array([0.4, 0.1j, -0.2, 0.0]), 0.3 * np.eye(8))
        prep = nm.FieldPreparation.from_system(s, "law")
        forces = [float(s.constitutive_force(s.z, np.outer(a, a.conj()))[0])
                  for a in (nm.sample_preparation(s, prep, rng) for _ in range(40000))]
        se = float(np.std(forces)) / math.sqrt(len(forces))
        self.assertLess(abs(float(np.mean(forces)) - float(s.constitutive_force(s.z, s.R)[0])), 4.0 * se)


if __name__ == "__main__":
    unittest.main()

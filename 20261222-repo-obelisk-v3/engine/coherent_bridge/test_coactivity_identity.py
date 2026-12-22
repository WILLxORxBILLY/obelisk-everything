"""Sum-and-difference coactivity acquisition against the engine's port laws.

The generative system is separate from the estimator. Samples are drawn from the
predictive variances the engine reports; the estimator receives those samples and
the declared coefficients, floor, and gain.
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge import noisy_memory as nm
    from engine.coherent_bridge.coactivity_acquisition import (
        allocated_variance,
        allocation,
        estimate_from_second_moments,
        ideal_two_port,
        sum_difference_design,
        three_port_design,
    )
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem, g_coupling
    from engine.coherent_bridge.obelisk_system import (
        ProcessNoise,
        anomalous_covariance,
        complex_covariance,
    )
    from engine.coherent_bridge.smooth_profiles import SmoothCell

ORDERS = (12, 8, 16)


def _system():
    cells = [
        SmoothCell(0.60, 0.30, 0.0),
        SmoothCell(0.60, 0.30, 0.9),
        SmoothCell(0.45, 0.15, 2.6),
        SmoothCell(0.80, 0.20, 4.2),
    ]
    return ConstitutiveMemorySystem(
        "A", cells, [(0, 1)], k0=1.8, orders=ORDERS, roughness_scale="none")


@unittest.skipUnless(HAS_NUMPY, "NumPy required")
class CoactivityAcquisitionTests(unittest.TestCase):
    def test_two_formulas_match_the_engine_covariance_and_one_phase_does_not(self) -> None:
        system = _system()
        be, bf = system.ports[0]
        z = np.array([0.4])
        coupling = float(g_coupling(z, system.alpha)[0])
        H = system.build_hamiltonian(
            poly_coeffs=(0.0, 0.3), residual_mode="antisymmetric", theta_flow=0.4)
        rng = np.random.default_rng(11)
        drawn = rng.normal(size=(2 * system.dim, 2 * system.dim))
        noise = ProcessNoise.from_real_diffusion(0.05 * drawn @ drawn.T + 0.01 * np.eye(2 * system.dim))
        P = system.stationary_covariance(H, process_noise=noise, K_loss=system.generator(z))
        system.set_gaussian_state(np.zeros(system.dim, dtype=complex), P)
        C = complex_covariance(system.P_cl)
        q = float(np.real(np.vdot(be, C @ bf)))
        self.assertAlmostEqual(q, nm.stationary_coactivity(system, coupling, noise, H), places=10)
        self.assertGreater(float(np.linalg.norm(anomalous_covariance(system.P_cl))), 1e-3)

        two = sum_difference_design(be, bf)
        three = three_port_design(be, bf)

        def intensity(direction: np.ndarray) -> float:
            return float(np.real(np.vdot(direction, C @ direction)))

        self.assertAlmostEqual(
            sum(a * intensity(u) for a, u in zip(two["coefficients"], two["directions"])), q, places=10)
        self.assertAlmostEqual(
            sum(a * intensity(u) for a, u in zip(three["coefficients"], three["directions"])), q, places=10)

        obs = 0.05
        one_phase = system.predict_port_reading(be, zeta=0.0, phase=0.0, obs_var=obs)
        self.assertGreater(abs(one_phase["predictive_var"] - 0.5 - obs - intensity(be)), 1e-3)
        phases = []
        for phase in (0.0, math.pi / 2):
            pred = system.predict_port_reading(be, zeta=0.0, phase=phase, obs_var=obs)
            phases.append(pred["predictive_var"] - 0.5 - obs)
        self.assertAlmostEqual(0.5 * (phases[0] + phases[1]), intensity(be), places=10)

        with self.assertRaises(ValueError):
            sum_difference_design(be, be)

    def test_allocation_identity_and_the_orthonormal_reduction(self) -> None:
        coefficients = (0.5, -0.5)
        variances = (1.2, 0.8)
        total = 100
        counts = allocation(coefficients, variances, total)
        self.assertEqual(int(counts.sum()), total)
        # n ∝ |a| V, so the two counts are in the ratio of the variances.
        self.assertAlmostEqual(counts[0] / counts[1], variances[0] / variances[1], delta=0.05)
        var = allocated_variance(coefficients, variances, counts)
        weight = sum(abs(a) * v for a, v in zip(coefficients, variances))
        self.assertAlmostEqual(total * var, 2.0 * weight ** 2, delta=2.0 * weight ** 2 * 0.02)

        # Orthonormal ports, common floor: the ideal formula is this identity with V = I + ν.
        intensity_e, intensity_f, floor = 0.2, 0.4, 0.05
        v_plus = (intensity_e + intensity_f) / 2.0 + floor
        # I(u±) = (Ie+If)/2 ± q, and the two |a| are 1/2, so |a|V sums to (Ie+If)/2 + floor
        # only after the ±q terms cancel. Check that cancellation directly.
        q = 0.05
        variances_pm = (v_plus + q, v_plus - q)
        counts_pm = allocation((0.5, -0.5), variances_pm, 10_000)
        got = 10_000 * allocated_variance((0.5, -0.5), variances_pm, counts_pm)
        self.assertAlmostEqual(got, ideal_two_port(intensity_e, intensity_f, floor), delta=0.05)

    def test_pilot_then_frozen_allocation_on_engine_laws(self) -> None:
        system = _system()
        be, bf = system.ports[0]
        z = np.array([0.4])
        coupling = float(g_coupling(z, system.alpha)[0])
        H = system.build_hamiltonian(
            poly_coeffs=(0.0, 0.3), residual_mode="antisymmetric", theta_flow=0.4)
        noise = ProcessNoise.distributed(0.05)
        P = system.stationary_covariance(H, process_noise=noise, K_loss=system.generator(z))
        system.set_gaussian_state(np.zeros(system.dim, dtype=complex), P)
        design = sum_difference_design(be, bf)
        obs = 0.05
        # Generative variances, kept on the harness side. The estimator never receives them.
        laws = []
        for direction in design["directions"]:
            pair = []
            for phase in (0.0, math.pi / 2):
                pred = system.predict_port_reading(direction, zeta=0.0, phase=phase, obs_var=obs)
                pair.append(pred["predictive_var"])
            laws.append(tuple(pair))
        # One series per direction: the variance of the averaged two-phase intensity estimator
        # is the average of the two second-moment variances, divided by gain². Pilot uses that
        # reading's sample variance as V in the allocation formula.
        pilot_n = 40
        estimate_n = 400
        rng = np.random.default_rng(3)
        q = nm.stationary_coactivity(system, coupling, noise, H)
        slope = nm.coactivity_slope(system, coupling, noise, H)["slope"]
        estimates = []
        for _ in range(30):
            pilot_vars = []
            for pair in laws:
                acc = []
                for variance in pair:
                    sample = rng.normal(0.0, math.sqrt(variance), size=pilot_n)
                    acc.append(float(np.mean(sample * sample)))
                pilot_vars.append(0.5 * (acc[0] + acc[1]))
            counts = allocation(design["coefficients"], pilot_vars, estimate_n)
            moments = []
            for pair, n_shots in zip(laws, counts):
                got = []
                for variance in pair:
                    sample = rng.normal(0.0, math.sqrt(variance), size=int(n_shots))
                    got.append(float(np.mean(sample * sample)))
                moments.append(tuple(got))
            estimates.append(estimate_from_second_moments(
                design["coefficients"], moments, floor=0.5 + obs, gain=1.0))
        estimates = np.asarray(estimates)
        sigma = abs(float(estimates.std(ddof=1)))
        self.assertLess(abs(float(estimates.mean()) - q), 4.0 * sigma / math.sqrt(len(estimates)))
        # Delta-method interval on g, labeled as an approximation. Coverage is not a theorem.
        half = 1.96 * sigma / slope
        g_hat = coupling + (float(estimates.mean()) - q) / slope
        self.assertGreater(slope, 0.0)
        self.assertLess(abs(g_hat - coupling), half)

        # Overlap cancels for unit ports when each direction is given variance I(u)+floor.
        # Using the average of two unequal phase variances as that one variance is the
        # approximation checked here; it matches the ideal formula on this fixture.
        Ie = float(np.real(np.vdot(be, complex_covariance(P) @ be)))
        If = float(np.real(np.vdot(bf, complex_covariance(P) @ bf)))
        ideal = ideal_two_port(Ie, If, 0.5 + obs)
        averaged = [0.5 * (pair[0] + pair[1]) for pair in laws]
        native_var = allocated_variance(
            design["coefficients"], averaged, allocation(design["coefficients"], averaged, 10_000))
        self.assertAlmostEqual(10_000 * native_var, ideal, places=6)


if __name__ == "__main__":
    unittest.main()

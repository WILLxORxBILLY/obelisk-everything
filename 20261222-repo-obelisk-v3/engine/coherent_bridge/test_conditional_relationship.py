"""Conditional relationship memory and the triple intensity reading.

theory/dynamics/conditional-relationship-memory.md

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_conditional_relationship
"""
from __future__ import annotations

import math
import unittest
from fractions import Fraction

try:
    import numpy as np
    from scipy.optimize import root_scalar

    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


def _phase_potential(theta, k, lam):
    t1, t2, t3 = theta
    pairs = np.cos(t1 - t2) + np.cos(t2 - t3) + np.cos(t3 - t1)
    triples = (
        np.cos(2 * t1 - t2 - t3)
        + np.cos(2 * t2 - t3 - t1)
        + np.cos(2 * t3 - t1 - t2)
    )
    return -k * pairs - (lam / 3.0) * triples


def _relative_curvatures(theta, k, lam):
    """Eigenvalues of the Hessian on the plane orthogonal to a common rotation."""
    step = 1e-4
    hessian = np.zeros((3, 3))
    for i in range(3):
        for j in range(3):
            ei, ej = np.zeros(3), np.zeros(3)
            ei[i] = step
            ej[j] = step
            hessian[i, j] = (
                _phase_potential(theta + ei + ej, k, lam)
                - _phase_potential(theta + ei - ej, k, lam)
                - _phase_potential(theta - ei + ej, k, lam)
                + _phase_potential(theta - ei - ej, k, lam)
            ) / (4 * step * step)
    basis = np.array([[1.0, 1.0], [-1.0, 1.0], [0.0, -2.0]])
    basis[:, 0] /= np.linalg.norm(basis[:, 0])
    basis[:, 1] -= basis[:, 0] * np.dot(basis[:, 0], basis[:, 1])
    basis[:, 1] /= np.linalg.norm(basis[:, 1])
    return np.linalg.eigvalsh(basis.T @ hessian @ basis)


def _memory_force(z, gamma):
    z = np.asarray(z, float)
    other = np.array([
        np.tanh(z[1]) * np.tanh(z[2]),
        np.tanh(z[2]) * np.tanh(z[0]),
        np.tanh(z[0]) * np.tanh(z[1]),
    ])
    return z - z ** 3 + gamma / np.cosh(z) ** 2 * other


def _symmetric_root(gamma, loop):
    """Quiet equilibrium with equal magnitudes. ``loop`` is the sign of tanh z2 tanh z3 at z1>0."""

    def residual(z):
        return z - z ** 3 + gamma / np.cosh(z) ** 2 * loop * np.tanh(z) ** 2

    bracket = (1.0, 4.0) if loop > 0 else (0.05, 1.0)
    return root_scalar(residual, bracket=bracket).root


def _sector_state(gamma, loop):
    z = _symmetric_root(gamma, loop)
    if loop > 0:
        return np.array([z, -z, -z])
    return np.array([z, z, -z])


def _jacobian_eigs(z, gamma):
    step = 1e-7
    jacobian = np.zeros((3, 3))
    for i in range(3):
        shift = np.zeros(3)
        shift[i] = step
        jacobian[:, i] = (_memory_force(z + shift, gamma) - _memory_force(z - shift, gamma)) / (2 * step)
    return np.linalg.eigvalsh(jacobian)


def _isserlis(indices, covariance):
    items = list(range(len(indices)))

    def pairings(remaining):
        if not remaining:
            yield []
            return
        first = remaining[0]
        for position in range(1, len(remaining)):
            partner = remaining[position]
            rest = remaining[1:position] + remaining[position + 1:]
            for pairing in pairings(rest):
                yield [(first, partner)] + pairing

    total = Fraction(0)
    for pairing in pairings(items):
        term = Fraction(1)
        for left, right in pairing:
            term *= covariance[indices[left]][indices[right]]
        total += term
    return total


def _triple_intensity(sign):
    """Exact E[I1 I2 I3] for the proper complex Gaussian with the stated real covariance."""
    c12 = Fraction(sign, 4)
    c = Fraction(1, 4)
    matrix = [
        [Fraction(1), c12, c],
        [c12, Fraction(1), c],
        [c, c, Fraction(1)],
    ]
    real = [[Fraction(0) for _ in range(6)] for _ in range(6)]
    for i in range(3):
        for j in range(3):
            real[i][j] = matrix[i][j] / 2
            real[i + 3][j + 3] = matrix[i][j] / 2
    total = Fraction(0)
    for mask in range(8):
        indices = []
        for axis in range(3):
            base = axis + 3 if mask & (1 << axis) else axis
            indices.extend((base, base))
        total += _isserlis(indices, real)
    return total


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ConditionalRelationshipTests(unittest.TestCase):
    def test_phase_curvatures_separate_the_two_arrangements(self):
        aligned = np.zeros(3)
        splay = np.array([0.0, 2.0 * math.pi / 3.0, 4.0 * math.pi / 3.0])
        for k, lam in ((1.0, 0.0), (1.0, 0.6), (2.0, 0.5)):
            self.assertTrue(np.allclose(_relative_curvatures(aligned, k, lam), 3 * (k + lam), atol=1e-4))
            self.assertTrue(np.allclose(_relative_curvatures(splay, k, lam), 3 * lam - 1.5 * k, atol=1e-4))
        # k>0 and lambda>k/2 stabilizes both; the first harmonic alone does not stabilize the splay.
        self.assertGreater(min(_relative_curvatures(splay, 1.0, 0.6)), 0.0)
        self.assertLess(max(_relative_curvatures(splay, 1.0, 0.0)), 0.0)
        self.assertGreater(min(_relative_curvatures(aligned, 1.0, 0.0)), 0.0)

    def test_product_term_is_three_way_and_gauge_equivariant(self):
        gamma = 0.2
        point = np.array([0.3, -0.4, 0.7])
        step = 1e-5
        mixed = (
            _memory_force(point + np.array([0, step, step]), gamma)[0]
            - _memory_force(point + np.array([0, step, -step]), gamma)[0]
            - _memory_force(point + np.array([0, -step, step]), gamma)[0]
            + _memory_force(point + np.array([0, -step, -step]), gamma)[0]
        ) / (4 * step * step)
        expected = gamma * np.prod(1 / np.cosh(point) ** 2)
        self.assertAlmostEqual(mixed, expected, places=6)

        signs = np.array([1.0, -1.0, 1.0])  # flip node 2: edges 12 and 23
        flipped = np.array([
            signs[0] * signs[1] * point[0],
            signs[1] * signs[2] * point[1],
            signs[2] * signs[0] * point[2],
        ])
        self.assertAlmostEqual(np.prod(np.tanh(point)), np.prod(np.tanh(flipped)), places=12)
        expected_force = signs[0] * signs[1] * _memory_force(point, gamma)[0]
        self.assertAlmostEqual(_memory_force(flipped, gamma)[0], expected_force, places=10)

    def test_quiet_equilibria_shift_with_the_loop_and_stay_stable(self):
        gamma = 0.2
        positive = _sector_state(gamma, +1)
        negative = _sector_state(gamma, -1)
        self.assertLess(np.linalg.norm(_memory_force(positive, gamma)), 1e-8)
        self.assertLess(np.linalg.norm(_memory_force(negative, gamma)), 1e-8)
        self.assertLess(_jacobian_eigs(positive, gamma).max(), -1.0)
        self.assertLess(_jacobian_eigs(negative, gamma).max(), -1.0)
        # Corners are equilibria only when the product term is absent.
        self.assertGreater(abs(_memory_force(np.ones(3), gamma)[0]), 1e-3)
        self.assertLess(np.linalg.norm(_memory_force(np.ones(3), 0.0)), 1e-12)

        delta = math.tanh(positive[0]) - math.tanh(negative[0])
        self.assertAlmostEqual(delta, 0.020555492075929438, places=8)
        # First-order shift: sech(1)^4 * tanh(1)^2 * gamma.
        sech2 = 1 / math.cosh(1) ** 2
        predicted = sech2 ** 2 * math.tanh(1) ** 2 * gamma
        self.assertAlmostEqual(delta, predicted, delta=2e-4)

        self.assertLess(_jacobian_eigs(_sector_state(1.25, -1), 1.25).max(), 0.0)
        self.assertGreater(_jacobian_eigs(_sector_state(1.5, -1), 1.5).max(), 0.0)

    def test_returned_field_still_sees_the_conditional_edge(self):
        """q is back at a probe (epsilon, 0). The initial cross-velocity is alpha tanh(z12)."""
        gamma, alpha, epsilon = 0.2, 0.4, 0.05
        positive = _sector_state(gamma, +1)
        negative = _sector_state(gamma, -1)
        cross_positive = alpha * math.tanh(positive[0]) * epsilon
        cross_negative = alpha * math.tanh(negative[0]) * epsilon
        self.assertGreater(cross_positive - cross_negative, 4e-4)
        # The product of the three couplings keeps the loop sign.
        self.assertGreater(np.prod(np.tanh(positive)), 0.0)
        self.assertLess(np.prod(np.tanh(negative)), 0.0)

    def test_triple_intensity_cumulant_is_the_closure_phase(self):
        for sign, triple, cumulant in ((1, Fraction(39, 32), Fraction(1, 32)), (-1, Fraction(37, 32), Fraction(-1, 32))):
            moment = _triple_intensity(sign)
            self.assertEqual(moment, triple)
            self.assertEqual(moment - 3 * Fraction(17, 16) + 2, cumulant)
        # Pair intensities see only |Cij|^2.
        self.assertEqual(1 + Fraction(1, 16), Fraction(17, 16))

    def test_parity_law_is_invisible_to_pairs_and_has_a_hidden_product_model(self):
        for tau in (0, Fraction(1, 2), 1):
            configs = [(a, b, c) for a in (-1, 1) for b in (-1, 1) for c in (-1, 1)]

            def moment(axes):
                total = 0
                for config in configs:
                    weight = (1 + tau * config[0] * config[1] * config[2]) / 8
                    value = 1
                    for axis in axes:
                        value *= config[axis]
                    total += weight * value
                return total

            self.assertEqual(moment((0,)), 0)
            self.assertEqual(moment((0, 1)), 0)
            self.assertEqual(moment((0, 1, 2)), tau)

        # Eight hidden atoms, each a product point mass. No visible three-body term.
        tau = Fraction(1, 2)
        even = [c for c in [(a, b, c) for a in (-1, 1) for b in (-1, 1) for c in (-1, 1)] if c[0] * c[1] * c[2] == 1]
        odd = [c for c in [(a, b, c) for a in (-1, 1) for b in (-1, 1) for c in (-1, 1)] if c[0] * c[1] * c[2] == -1]
        weight_even = ((1 + tau) / 2) / 4
        weight_odd = ((1 - tau) / 2) / 4
        atoms = [(config, weight_even) for config in even] + [(config, weight_odd) for config in odd]
        triple = sum(weight * config[0] * config[1] * config[2] for config, weight in atoms)
        pair = sum(weight * config[0] * config[1] for config, weight in atoms)
        self.assertEqual(triple, tau)
        self.assertEqual(pair, 0)


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ConditionalWriteProtocolTests(unittest.TestCase):
    """Write, return, and read. Equilibria are reached by clamps, not assigned."""

    @classmethod
    def setUpClass(cls):
        from engine.coherent_bridge.conditional_relationship_protocol import run_protocol

        cls.out = run_protocol()

    def test_coupled_memory_is_written_retained_and_read(self):
        out = self.out
        coupled = out["coupled"]
        independent = out["independent_well"]
        reset = out["reset_memory"]
        self.assertEqual(out["apex_alpha"], -2.0)
        for arm in (*coupled.values(), *independent.values(), *reset.values()):
            self.assertEqual(arm["apex_alpha"], -2.0)
            self.assertLess(arm["retained_field_error"], 1e-12)
            self.assertGreater(arm["preparation_impulse"], 0.0)

        z_pos = coupled["positive"]["z_retained"][0]
        z_neg = coupled["negative"]["z_retained"][0]
        self.assertGreater(out["coupled_z_gap"], 0.04)
        self.assertAlmostEqual(z_pos, 1.02328, delta=2e-3)
        self.assertAlmostEqual(z_neg, 0.97443, delta=2e-3)
        self.assertGreater(coupled["positive"]["loop_sign"], 0.0)
        self.assertLess(coupled["negative"]["loop_sign"], 0.0)
        # The probe reads the retained relationship, which is the tanh gap of this edge.
        self.assertAlmostEqual(
            math.tanh(z_pos) - math.tanh(z_neg), out["coupled_reading_gap"], delta=1e-5
        )
        self.assertGreater(out["coupled_reading_gap"], 0.015)

        self.assertLess(abs(out["independent_z_gap"]), 1e-3)
        self.assertLess(abs(out["independent_reading_gap"]), 1e-3)
        self.assertEqual(out["reset_reading_gap"], 0.0)
        self.assertEqual(out["reset_homodyne_gap"], 0.0)
        for arm in reset.values():
            self.assertTrue(all(abs(z) < 1e-15 for z in arm["z_probe_before"]))

        step_gap = coupled["positive"]["cross_velocity_step"] - coupled["negative"]["cross_velocity_step"]
        self.assertAlmostEqual(step_gap, out["coupled_reading_gap"], delta=1e-4)

        self.assertAlmostEqual(out["measurement_sd"], 1.0 / math.sqrt(2.0), places=6)
        self.assertGreater(out["confusion_probability"], 0.49)
        self.assertLess(abs(out["coupled_homodyne_gap"]), 2e-3)
        for name in ("positive", "negative"):
            self.assertLess(abs(coupled[name]["probe_disturbance"]), 2e-3)
        self.assertGreater(
            coupled["negative"]["preparation_impulse"], coupled["positive"]["preparation_impulse"]
        )
        self.assertAlmostEqual(
            coupled["positive"]["probe_impulse"], coupled["negative"]["probe_impulse"], places=6
        )


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class CommonProbeSearchTests(unittest.TestCase):
    """The probe search keeps the same writes. Five percent is a repeated fresh preparation."""

    @classmethod
    def setUpClass(cls):
        from engine.coherent_bridge.conditional_relationship_protocol import search_common_probe

        cls.probe = search_common_probe()

    def test_five_percent_is_repeated_preparations_inside_the_disturbance_limit(self):
        probe = self.probe
        self.assertEqual(probe["apex_alpha"], -2.0)
        self.assertEqual(probe["loop_coupling"], 0.2)
        self.assertEqual(probe["pair_index"], probe["disagreed_pair"])
        self.assertLessEqual(probe["lasting_disturbance"], probe["disturbance_limit"])
        self.assertLessEqual(probe["independent_lasting"], probe["disturbance_limit"])
        self.assertGreater(probe["separation"], 0.5)
        self.assertGreater(probe["one_shot_error"], 0.2)
        self.assertGreaterEqual(probe["shots"], 2)
        self.assertLessEqual(probe["repeated_error"], 0.05)
        self.assertLess(abs(probe["reset_separation"]), 1e-6)
        self.assertGreater(probe["independent_separation"], 0.8 * probe["separation"])
        self.assertLessEqual(probe["repeated_shift"], probe["disturbance_limit"])
        self.assertGreater(probe["repeated_separation"], 0.95 * probe["separation"])
        for name in ("positive", "negative"):
            self.assertGreater(probe["preparation_impulse"][name], probe["probe_impulse"][name])
            self.assertAlmostEqual(
                probe["cost_for_error"][name],
                probe["preparation_impulse"][name] + probe["shots"] * probe["probe_impulse"][name],
            )


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ConditionalEdgeProbeTests(unittest.TestCase):
    """The matched-write edge, with the opposite-sign readout excluded."""

    @classmethod
    def setUpClass(cls):
        from engine.coherent_bridge.conditional_relationship_protocol import search_conditional_probe

        cls.probe = search_conditional_probe()

    def test_conditional_probe_uses_the_sequential_likelihood(self):
        probe = self.probe
        self.assertEqual(probe["readout"], "conditional-memory")
        self.assertEqual(probe["apex_alpha"], -2.0)
        self.assertEqual(probe["pair_index"], 0)
        self.assertLessEqual(probe["lasting_disturbance"], probe["disturbance_limit"])
        self.assertLessEqual(probe["independent_lasting"], probe["disturbance_limit"])
        self.assertLess(probe["independent_separation"], 0.05 * probe["settled_separation"])
        self.assertLess(abs(probe["reset_separation"]), 1e-6)
        self.assertGreater(probe["one_shot_error"], 0.4)
        self.assertGreater(probe["shots"], 1000)
        self.assertLessEqual(probe["repeated_error"], 0.05)
        self.assertGreater(probe["per_read_log_likelihood_ratio"], 0.0)
        self.assertGreater(probe["sequential_log_likelihood_ratio"], 5.0)
        for name in ("positive", "negative"):
            self.assertAlmostEqual(
                probe["cost_for_error"][name],
                probe["preparation_impulse"][name] + probe["shots"] * probe["probe_impulse"][name],
            )


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ConditionalAcquisitionTests(unittest.TestCase):
    """The benchmark's observe/update cycle, its tail bound, and the information-per-cost line."""

    @classmethod
    def setUpClass(cls):
        from engine.coherent_bridge.conditional_relationship_protocol import justify_conditional_acquisition

        cls.acquisition = justify_conditional_acquisition()

    def test_sampled_tail_and_queried_edge_controls(self):
        acquisition = self.acquisition
        self.assertEqual(acquisition["covariance_max_abs"], 0.0)
        self.assertLess(acquisition["fixed_point_residual"], 1e-5)
        self.assertLess(acquisition["contraction"], 1.0)
        self.assertLess(acquisition["mean_return_norm"], 1.0)
        self.assertGreater(acquisition["separation_floor"], 0.0)
        self.assertGreaterEqual(acquisition["separation_ceiling"], acquisition["settled_separation"])
        self.assertLessEqual(acquisition["disturbance_ceiling"], acquisition["disturbance_limit"])
        self.assertFalse(acquisition["uniform_certificate_established"])
        self.assertTrue(acquisition["sampled_extrapolation"])
        self.assertLessEqual(acquisition["conditional_shots"], acquisition["benchmark_shots"])
        self.assertIn("nine evaluations", acquisition["optimization_scope"])
        ledger = acquisition["read_cost_ledger"]
        self.assertAlmostEqual(
            ledger["hand_return_ledger"],
            ledger["probe_impulse"] + ledger["field_before_tap"],
        )
        self.assertAlmostEqual(ledger["observe_cycle"], ledger["probe_impulse"])
        for separation in acquisition["measured_separations"][1:]:
            self.assertGreaterEqual(separation + 1e-12, acquisition["separation_floor"])
        for disturbance in acquisition["measured_disturbances"]:
            self.assertLessEqual(disturbance, acquisition["disturbance_ceiling"] + 1e-12)
        self.assertLess(acquisition["port_after_update"], 1e-8)
        self.assertGreater(acquisition["retained_separation"], 3.0 * acquisition["transmitted_separation"])
        self.assertLess(abs(acquisition["independent_separation"]), 1e-4)
        self.assertEqual(acquisition["reset_separation"], 0.0)
        self.assertLessEqual(acquisition["optimized_disturbance"], acquisition["disturbance_limit"])
        self.assertGreater(acquisition["information_per_cost"], 6.0e-6)
        self.assertAlmostEqual(acquisition["optimized_impulse"], acquisition["optimized_strength"])


if __name__ == "__main__":
    unittest.main()

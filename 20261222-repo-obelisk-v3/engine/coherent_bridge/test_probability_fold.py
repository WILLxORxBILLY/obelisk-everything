"""Checks for theory/acquisition/probability-fold.md."""
from __future__ import annotations

from fractions import Fraction
import math
import unittest

try:
    import numpy as np
    from scipy.stats import norm
    from engine.coherent_bridge import coactivity_overhead as co
    from engine.coherent_bridge import probability_fold as pf
    from engine.coherent_bridge.coactivity_acquisition import homodyne_row
    from engine.coherent_bridge.obelisk_system import complex_covariance
    HAVE = True
except ImportError:
    HAVE = False


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class CoinAndScoreTests(unittest.TestCase):
    def test_two_squares_make_the_contrast_a_probability(self) -> None:
        # V+ = 2.4, V- = 1.6, so a = 2, q = 0.4, r = 0.2, and plus wins with probability 0.6.
        self.assertAlmostEqual(pf.plus_win_probability(0.2), 0.6, places=12)
        rng = np.random.default_rng(0)
        wins = 0
        trials = 40_000
        for _ in range(trials):
            plus = rng.normal(scale=math.sqrt(2.4), size=2)
            minus = rng.normal(scale=math.sqrt(1.6), size=2)
            wins += float(np.dot(plus, plus) > np.dot(minus, minus))
        self.assertAlmostEqual(wins / trials, 0.6, delta=0.01)

    def test_signed_score_is_the_contrast_and_entropy_is_not(self) -> None:
        for contrast, probability in ((-0.2, 0.4), (0.0, 0.5), (0.2, 0.6)):
            self.assertAlmostEqual(pf.signed_reference_contrast(probability), contrast * pf.LOG2_3, places=12)
        # The table in the note: entropy deficit 0.029049 bits, signed contrast ±0.316993 bits.
        self.assertAlmostEqual(pf.entropy_deficit(0.2), pf.entropy_deficit(-0.2), places=12)
        self.assertAlmostEqual(pf.entropy_deficit(0.2), 0.029049, places=5)
        self.assertAlmostEqual(pf.signed_reference_contrast(0.6), 0.316993, places=5)
        self.assertAlmostEqual(pf.signed_reference_contrast(0.4), -0.316993, places=5)
        self.assertGreater(pf.signed_reference_contrast(0.6), 0.0)
        # Near balance the deficit is the quadratic r^2 / (2 ln 2).
        contrast = 0.01
        self.assertAlmostEqual(pf.entropy_deficit(contrast), contrast ** 2 / (2.0 * math.log(2.0)), delta=1e-8)
        # The average of the bit scores is the signed contrast.
        self.assertAlmostEqual(
            0.6 * pf.bit_score(True) + 0.4 * pf.bit_score(False),
            pf.signed_reference_contrast(0.6), places=12)

    def test_fraction_and_total_keep_the_likelihood(self) -> None:
        rng = np.random.default_rng(1)
        plus = rng.normal(scale=math.sqrt(2.4), size=7)
        minus = rng.normal(scale=math.sqrt(1.6), size=7)
        energy_plus, energy_minus, count = pf.energy_totals(plus, minus)
        fraction, total = pf.fraction_and_total(energy_plus, energy_minus)
        self.assertAlmostEqual(fraction * total, energy_plus, places=12)
        self.assertAlmostEqual((1.0 - fraction) * total, energy_minus, places=12)
        raw = float(np.sum(norm.logpdf(plus, scale=math.sqrt(2.4)))
                    + np.sum(norm.logpdf(minus, scale=math.sqrt(1.6))))
        folded = pf.gaussian_energy_loglik(energy_plus, energy_minus, count, 2.4, 1.6)
        self.assertAlmostEqual(raw, folded, places=10)
        self.assertAlmostEqual(pf.contrast_estimate(energy_plus, energy_minus, count),
                               (energy_plus - energy_minus) / 14.0, places=12)


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class InformationTests(unittest.TestCase):
    def test_fraction_retains_m_over_m_plus_one_of_the_efficient_information(self) -> None:
        for count in (1, 2, 9, 99):
            self.assertAlmostEqual(pf.retained_fraction(count), count / (count + 1.0), places=12)
            self.assertAlmostEqual(
                pf.fraction_information(count, 0.0) / pf.efficient_contrast_information(count, 0.0),
                count / (count + 1.0), places=12)
        for count, contrast in ((1, 0.5), (2, -0.8), (9, 0.2)):
            self.assertAlmostEqual(
                pf.fraction_information(count, contrast),
                pf.retained_fraction(count) * pf.efficient_contrast_information(count, contrast),
                places=12)
        # Four-reading comparison bit: half the efficient information at balance, less once r moves.
        self.assertAlmostEqual(pf.comparison_bit_information(0.0) / pf.efficient_contrast_information(2, 0.0),
                               0.5, places=12)
        self.assertLess(pf.comparison_bit_information(0.5) / pf.efficient_contrast_information(2, 0.5), 0.5)

    def test_entropy_slope_is_the_gaussian_fisher(self) -> None:
        slope = pf.entropy_slope(2.5, 0.4)
        self.assertAlmostEqual(pf.fisher_from_entropy_slope(slope), 0.5 * (0.4 / 2.5) ** 2, places=12)

    def test_at_balance_the_best_port_still_beats_the_full_pair(self) -> None:
        # x1^2 >= q'^2 + a'^2, so both overheads are at least 1 and the pair is smaller.
        coactivity_only, full_pair = pf.balance_overheads(5.0, 3.0, 4.0)
        self.assertAlmostEqual(coactivity_only, 25.0 / 9.0, places=12)
        self.assertAlmostEqual(full_pair, 25.0 / 25.0, places=12)
        self.assertGreaterEqual(coactivity_only, full_pair)
        self.assertGreaterEqual(full_pair, 1.0)

    def test_two_modes_drop_nothing_at_zero_and_the_comb_drops_the_common_power(self) -> None:
        e = np.array([1.0, 0.0])
        f = np.array([0.0, 1.0])
        for gap in (0.0, 1.0, 3.0):
            _t, _c, derivative = co.stationary_pair(np.diag([gap, -gap]), 0.0, e, f)
            operator, contrast, common = pf.port_slopes(derivative, e, f)
            self.assertAlmostEqual(common, 0.0, places=9)
            coactivity_only, full_pair = pf.balance_overheads(operator, contrast, common)
            self.assertAlmostEqual(coactivity_only, 1.0 + gap * gap, places=8)
            self.assertAlmostEqual(full_pair, coactivity_only, places=8)
        levels, first, second = co.comb_family(30.0, 12)
        _t, _c, derivative = co.stationary_pair(np.diag(levels), 0.0, first, second)
        operator, contrast, common = pf.port_slopes(derivative, first, second)
        coactivity_only, full_pair = pf.balance_overheads(operator, contrast, common)
        scale = 1.0 + 30.0 ** 2
        self.assertGreater(coactivity_only / scale, 1.1)
        self.assertGreater(abs(common), 5.0 * abs(contrast))
        self.assertLess(full_pair, 20.0)

    def test_every_port_obeys_the_boundary_disk(self) -> None:
        # f(0)^2 + (f'(0)/eta)^2 <= 1, so the chord of S = T - i[G, T] stays inside sqrt(s).
        rng = np.random.default_rng(6)
        for _ in range(40):
            dim = int(rng.integers(2, 7))
            eta = float(rng.uniform(0.3, 12.0))
            levels = np.sort(rng.uniform(-0.5 * eta, 0.5 * eta, size=dim))
            levels[0], levels[-1] = -0.5 * eta, 0.5 * eta
            basis, _ = np.linalg.qr(rng.normal(size=(dim, 2)) + 1j * rng.normal(size=(dim, 2)))
            first, second = basis[:, 0], basis[:, 1]
            plus, minus = (first + second) / np.sqrt(2.0), (first - second) / np.sqrt(2.0)
            coupling = np.outer(plus, plus.conj()) - np.outer(minus, minus.conj())
            generator = np.diag(levels)
            port = rng.normal(size=dim) + 1j * rng.normal(size=dim)
            port = port / np.linalg.norm(port)
            value = float(np.real(np.vdot(port, coupling @ port)))
            slope = float(np.real(-1j * np.vdot(port, (generator @ coupling - coupling @ generator) @ port)))
            self.assertLessEqual(value ** 2 + (slope / eta) ** 2, 1.0 + 1e-9)

    def test_a_third_mode_can_raise_the_full_pair_overhead_by_a_fraction(self) -> None:
        # Exact rational certificate at n = 3, eta = 5, s^2 = 1/200: R = 26.0196282998... > 26.
        eta_frac = Fraction(5)
        s_sq = Fraction(1, 200)
        c_sq = 1 - s_sq
        tr_x2 = 2 * c_sq / (1 + eta_frac ** 2) + 8 * s_sq / (4 + eta_frac ** 2)
        tr_px_sq = 9 * c_sq * (s_sq ** 2) * (eta_frac ** 6) / ((1 + eta_frac ** 2) ** 2 * (4 + eta_frac ** 2) ** 2)
        det_sq = 16 * c_sq * (s_sq ** 2) * (eta_frac ** 6) / ((1 + eta_frac ** 2) ** 2 * (4 + eta_frac ** 2) ** 4)
        self.assertEqual(tr_x2, Fraction(235, 3016))
        self.assertEqual(tr_px_sq, Fraction(1791, 291_080_192))
        self.assertEqual(det_sq, Fraction(199, 15_299_902_592))
        den = tr_x2 ** 2 + tr_px_sq
        y_star = (1 + eta_frac ** 2) * den / 4
        self.assertGreater(y_star, tr_x2 / 2)
        self.assertLess(y_star * (y_star - tr_x2 / 2) ** 2, det_sq)

        levels, first, second = pf.zero_diagonal_witness(5.0, 1.0 / 200.0)
        s_f, c2_f, det2_f = pf.zero_diagonal_invariants(5.0, 1.0 / 200.0)
        derivative = pf.zero_coupling_derivative(levels, first, second)
        self.assertAlmostEqual(float(np.real(np.trace(derivative @ derivative))), s_f, places=14)
        m_0, m_x, _m_y, _m_z, _plane_op = pf.pauli_port_coordinates(derivative, first, second)
        self.assertAlmostEqual((2.0 * m_0) ** 2, c2_f, places=16)
        self.assertAlmostEqual(float(np.real(np.linalg.det(derivative))) ** 2, det2_f, places=18)
        ratio = pf.full_pair_ratio(levels, first, second)
        self.assertAlmostEqual(ratio, 26.0196282998, places=8)
        self.assertGreater(ratio, 26.0)
        # Note that levels in G = H / (2 k0) have spread eta, so H = 2 G has spread 2 eta.
        _t, _c, d_lyap = co.stationary_pair(np.diag(2.0 * levels), 0.0, first, second)
        op, q_slope, a_slope = pf.port_slopes(d_lyap, first, second)
        self.assertAlmostEqual(pf.balance_overheads(op, q_slope, a_slope)[1], ratio, places=9)

        # Purely real orthonormal witness on G = diag(0, 5/2, 5): R = 26.0099124176... > 26.
        e_real = np.array([50.0, 1.0, 0.0], dtype=complex) / math.sqrt(2501.0)
        f_real = np.array([-1.0, 50.0, 2500.0], dtype=complex) / math.sqrt(6_252_501.0)
        ratio_real = pf.full_pair_ratio([0.0, 2.5, 5.0], e_real, f_real)
        self.assertAlmostEqual(ratio_real, 26.0099124176, places=9)
        self.assertGreater(ratio_real, 26.0)

    def test_bifurcation_threshold_asymptotics_and_corrected_bounds(self) -> None:
        # Exact threshold eta_c = 2 sqrt(2): second-variation eigenvalue is positive iff eta^2 > 8.
        for eta in (1.5, 2.0, 2.8, 2.0 * math.sqrt(2.0)):
            rate = eta ** 2 * (math.sqrt(1.0 + eta ** 2) - 3.0) / (4.0 + eta ** 2)
            self.assertLessEqual(rate, 1e-15)
        for eta in (2.85, 3.0, 5.0):
            rate = eta ** 2 * (math.sqrt(1.0 + eta ** 2) - 3.0) / (4.0 + eta ** 2)
            self.assertGreater(rate, 0.0)

        # Analytic n = 3 family realizes eta^2 + 2 - 4 sqrt(2) / eta + O(eta^-2).
        for eta in (30.0, 100.0, 300.0):
            levels, first, second = pf.asymptotic_three_mode_witness(eta)
            ratio = pf.full_pair_ratio(levels, first, second)
            target = eta * eta + 2.0 - 4.0 * math.sqrt(2.0) / eta
            self.assertGreater(ratio, 1.0 + eta * eta)
            self.assertLess(abs(ratio - target), 25.0 / (eta * eta))

        # Corrected dimension-independent bounds hold across random instances and witnesses.
        rng = np.random.default_rng(19)
        for _ in range(60):
            dim = int(rng.integers(2, 9))
            eta = float(rng.uniform(0.2, 15.0))
            levels = np.sort(rng.uniform(-0.5 * eta, 0.5 * eta, size=dim))
            levels[0], levels[-1] = -0.5 * eta, 0.5 * eta
            basis, _ = np.linalg.qr(rng.normal(size=(dim, 2)) + 1j * rng.normal(size=(dim, 2)))
            first, second = basis[:, 0], basis[:, 1]
            derivative = pf.zero_coupling_derivative(levels, first, second)
            m_0, m_x, m_y, m_z, plane_op = pf.pauli_port_coordinates(derivative, first, second)
            # Pauli / sum-difference identities: Tr(X^2) = 2 m_x, u_+^H X u_- = m_z + i m_y.
            self.assertAlmostEqual(float(np.sum(np.abs(derivative) ** 2)), 2.0 * m_x, places=12)
            plus, minus = (first + second) / math.sqrt(2.0), (first - second) / math.sqrt(2.0)
            cross = complex(np.vdot(plus, derivative @ minus))
            self.assertAlmostEqual(cross.real, m_z, places=12)
            self.assertAlmostEqual(cross.imag, m_y, places=12)
            plane_ratio = (plane_op ** 2) / (m_0 ** 2 + m_x ** 2)
            full_ratio = pf.full_pair_ratio(levels, first, second)
            self.assertLessEqual(plane_ratio, pf.declared_plane_upper(eta) + 1e-10)
            self.assertLess(pf.declared_plane_upper(eta), 2.0 + eta * eta)
            self.assertLessEqual(full_ratio, pf.full_space_dimension_bound(eta, dim) + 1e-10)
            # Three-MUB readout on span{e, f} caps the declared-plane ratio at <= 4 for every eta.
            mub3_den = m_0 ** 2 + (m_x ** 2 + m_y ** 2 + m_z ** 2) / 3.0
            self.assertLessEqual((plane_op ** 2) / mub3_den, 4.0 + 1e-10)
            if dim == 2:
                self.assertAlmostEqual(m_0, 0.0, places=12)
                self.assertLessEqual(full_ratio, 1.0 + eta * eta + 1e-10)

        # Against an ambient port touching a hidden mode w, G = (eta/2)(e w^H + w e^H) sets m_0=m_y=m_z=0
        # and gives ||X||_op^2 / [m_0^2 + (m_x^2 + m_y^2 + m_z^2)/3] = 3(1 + eta^2/4).
        for eta in (4.0, 10.0):
            anc_levels = np.array([-0.5 * eta, 0.0, 0.5 * eta])
            e_anc = np.array([1.0 / math.sqrt(2.0), 0.0, 1.0 / math.sqrt(2.0)], dtype=complex)
            f_anc = np.array([0.0, 1.0, 0.0], dtype=complex)
            x_anc = pf.zero_coupling_derivative(anc_levels, e_anc, f_anc)
            m_0, m_x, m_y, m_z, _plane_op = pf.pauli_port_coordinates(x_anc, e_anc, f_anc)
            self.assertAlmostEqual(m_0, 0.0, places=14)
            self.assertAlmostEqual(m_y, 0.0, places=14)
            self.assertAlmostEqual(m_z, 0.0, places=14)
            ev = np.linalg.eigvalsh(x_anc)
            op2 = max(abs(float(ev[0])), abs(float(ev[-1]))) ** 2
            mub3_den = m_0 ** 2 + (m_x ** 2 + m_y ** 2 + m_z ** 2) / 3.0
            self.assertAlmostEqual(op2 / mub3_den, 3.0 * (1.0 + 0.25 * eta * eta), places=10)


@unittest.skipUnless(HAVE, "NumPy/SciPy required")
class IntervalAndPhaseTests(unittest.TestCase):
    def test_contrast_interval_covers_and_an_equal_floor_cancels(self) -> None:
        rng = np.random.default_rng(2)
        # Same added floor on both ports: the difference of means is still 2q = 0.8.
        covered = 0
        trials = 2_000
        count = 30
        for _ in range(trials):
            plus = rng.normal(scale=math.sqrt(2.4), size=count)
            minus = rng.normal(scale=math.sqrt(1.6), size=count)
            energy_plus, energy_minus, _n = pf.energy_totals(plus, minus)
            lo, hi = pf.contrast_interval(energy_plus, energy_minus, count)
            covered += int(lo <= 0.4 <= hi)
        self.assertGreater(covered / trials, 0.93)
        # A known equal floor shifts both variances and not the estimate's expectation.
        shifted = pf.contrast_estimate(count * 3.4, count * 2.6, count)
        self.assertAlmostEqual(shifted, 0.4, places=12)

    def test_two_independent_phases_average_to_the_complex_variance(self) -> None:
        rng = np.random.default_rng(3)
        dim = 3
        drawn = rng.normal(size=(2 * dim, 2 * dim))
        covariance = drawn @ drawn.T
        direction = rng.normal(size=dim) + 1j * rng.normal(size=dim)
        phase_0 = homodyne_row(direction, 0.0, "homodyne", 0.0, math.sqrt(2.0))
        phase_90 = homodyne_row(direction, 0.5 * math.pi, "homodyne", 0.0, math.sqrt(2.0))
        averaged = 0.5 * (float(phase_0 @ covariance @ phase_0) + float(phase_90 @ covariance @ phase_90))
        port = direction / np.linalg.norm(direction)
        self.assertAlmostEqual(averaged, float(np.real(np.vdot(port, complex_covariance(covariance) @ port))),
                               places=10)
        # The anomalous part is actually present, so the two phases disagree.
        self.assertGreater(abs(float(phase_0 @ covariance @ phase_0) - float(phase_90 @ covariance @ phase_90)),
                           1e-6)


def _gauss(re, im=0):
    return Fraction(re), Fraction(im)


def _add(a, b):
    return a[0] + b[0], a[1] + b[1]


def _mul(a, b):
    return a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]


def _ivt_beats_baseline(eta, radius, z_re, z_im):
    """Rational certificate that R > 1 + eta^2 for the three-level family."""
    z = _gauss(Fraction(z_re), Fraction(z_im))
    r = Fraction(radius)
    e0 = [_gauss(1), _gauss(r), _gauss(0)]
    f0 = [_mul(_gauss(-r), z), z, _gauss(1)]
    ne2 = sum(a[0] * a[0] + a[1] * a[1] for a in e0)
    nf2 = sum(a[0] * a[0] + a[1] * a[1] for a in f0)
    theta = [Fraction(-eta, 2), Fraction(0), Fraction(eta, 2)]
    raw = [[_gauss(0) for _ in range(3)] for _ in range(3)]
    for j in range(3):
        for k in range(3):
            term = _add(_mul(e0[j], (f0[k][0], -f0[k][1])), _mul(f0[j], (e0[k][0], -e0[k][1])))
            gap = theta[j] - theta[k]
            den = 1 + gap * gap
            raw[j][k] = _mul(term, (Fraction(1) / den, -gap / den))
            residual = _add(raw[j][k], _mul((0, gap), raw[j][k]))
            if residual != term:
                raise AssertionError("the resolvent equation failed")
    def form(vec):
        acc = _gauss(0)
        for j in range(3):
            image = _gauss(0)
            for k in range(3):
                image = _add(image, _mul(raw[j][k], vec[k]))
            acc = _add(acc, _mul((vec[j][0], -vec[j][1]), image))
        return acc

    ee, ff = form(e0), form(f0)
    if ee[1] != 0 or ff[1] != 0:
        raise AssertionError("a port form left the real line")
    common = (ee[0] / ne2 + ff[0] / nf2) ** 2 / (ne2 * nf2)
    trace = sum(raw[j][k][0] * raw[j][k][0] + raw[j][k][1] * raw[j][k][1]
                for j in range(3) for k in range(3))
    a, b, c = raw[0]
    d, e, f = raw[1]
    g, h, i = raw[2]

    def det_part(p, q, r):
        return _add(_add(_mul(p, _add(_mul(e, i), _mul(_gauss(-1), _mul(f, h)))),
                          _mul(_gauss(-1), _mul(q, _add(_mul(d, i), _mul(_gauss(-1), _mul(f, g)))))),
                    _mul(r, _add(_mul(d, h), _mul(_gauss(-1), _mul(e, g)))))

    det = det_part(a, b, c)
    if det[1] != 0:
        raise AssertionError("the determinant left the real line")
    scale = ne2 * nf2
    trace_norm = trace / scale
    # L_req^2 uses the normalized invariants. Tr(X^2) = trace / scale.
    # det(X) = det(X0) / scale^{3/2}, so det(X)^2 = det0^2 / scale^3.
    # The certificate in the unnormalized variables is det0^2 > L0 (L0 - trace/2)^2
    # with L0 = (1+eta^2)/4 * scale * ((trace/scale)^2 + (Tr P X0 scaled)^2).
    # The test checks the Sylvester identity and det^2 against the normalized trace only
    # when the common-strength term is carried by the caller. Here we return the pieces.
    trace_norm = trace / scale
    l_req = (1 + eta * eta) * (trace_norm ** 2 + common) / 4
    # det(X)² = det(X0)² / scale³, and the eigenvalue test is on X0.
    l0 = l_req * scale
    half = trace / 2
    certificate = det[0] ** 2 > l0 * (l0 - half) ** 2
    return trace_norm, det[0], certificate


class RationalWitnessTests(unittest.TestCase):
    def test_three_level_witnesses_beat_one_plus_eta_squared(self) -> None:
        cases = (
            (6, Fraction(1, 25), Fraction(-4, 125), Fraction(3, 125),
             Fraction(140022, 1806640625), Fraction(823630529, 15103592770)),
            (6, Fraction(1, 25), Fraction(-1, 25), Fraction(0),
             Fraction(22329, 361328125), Fraction(823730429, 15103592770)),
            (3, Fraction(1, 30), Fraction(-5, 390), Fraction(12, 390),
             Fraction(19003, 123581250), Fraction(387175144, 1926982109)),
        )
        for eta, radius, z_re, z_im, det_expected, trace_expected in cases:
            trace_norm, det, certified = _ivt_beats_baseline(eta, radius, z_re, z_im)
            self.assertEqual(det, det_expected)
            self.assertEqual(trace_norm, trace_expected)
            self.assertTrue(certified)


class PlaneComparisonTests(unittest.TestCase):
    def test_plane_norm_is_below_the_slope_bound_with_equality_in_two_modes(self) -> None:
        def parts(levels, first, second):
            derivative = pf.zero_coupling_derivative(levels, first, second)
            m0, mx, my, mz, plane = pf.pauli_port_coordinates(derivative, first, second)
            spread = float(max(levels) - min(levels))
            bound = abs(m0) + math.sqrt(1.0 + spread * spread) * abs(mx)
            return plane, bound, m0, mx

        plane, bound, _m0, _mx = parts([-1.5, 1.5], np.array([1, 0], dtype=complex), np.array([0, 1], dtype=complex))
        self.assertAlmostEqual(plane, bound, places=12)
        self.assertAlmostEqual(plane, 1.0 / math.sqrt(1.0 + 3.0 ** 2), places=12)

        e_real = np.array([50.0, 1.0, 0.0], dtype=complex) / math.sqrt(2501.0)
        f_real = np.array([-1.0, 50.0, 2500.0], dtype=complex) / math.sqrt(6_252_501.0)
        plane, bound, m0, mx = parts([0.0, 2.5, 5.0], e_real, f_real)
        self.assertLessEqual(plane, bound + 1e-12)
        self.assertGreater(bound - plane, 1e-4)

        rng = np.random.default_rng(4)
        for n in (3, 4, 5):
            for _ in range(20):
                eta = float(rng.uniform(0.2, 8.0))
                levels = np.sort(rng.uniform(-0.5 * eta, 0.5 * eta, size=n))
                levels[0], levels[-1] = -0.5 * eta, 0.5 * eta
                raw = rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2))
                frame, _ = np.linalg.qr(raw)
                plane, bound, _m0, _mx = parts(levels, frame[:, 0], frame[:, 1])
                self.assertLessEqual(plane, bound + 1e-9)

    def test_traceless_bound_shrinks_the_open_band(self) -> None:
        rng = np.random.default_rng(8)
        forced = 0
        for n in (2, 3, 4, 6):
            for _ in range(40):
                eta = float(rng.uniform(0.4, 9.0))
                levels = np.sort(rng.uniform(-0.5 * eta, 0.5 * eta, size=n))
                levels[0], levels[-1] = -0.5 * eta, 0.5 * eta
                raw = rng.normal(size=(n, 2)) + 1j * rng.normal(size=(n, 2))
                frame, _ = np.linalg.qr(raw)
                derivative = pf.zero_coupling_derivative(levels, frame[:, 0], frame[:, 1])
                y = float(np.real(np.trace(derivative @ derivative)))
                ratio = pf.full_pair_ratio(levels, frame[:, 0], frame[:, 1])
                s = 1.0 + eta * eta
                self.assertLessEqual(ratio, 4.0 * (n - 1) / (n * y) + 1e-8)
                if y >= 4.0 * (n - 1) / (n * s):
                    forced += 1
                    self.assertLessEqual(ratio, s + 1e-8)
        self.assertGreater(forced, 20)


if __name__ == "__main__":
    unittest.main()

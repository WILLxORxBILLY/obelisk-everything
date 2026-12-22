"""Checks of identities and constants stated in SOURCE_MAP.md section 4, rows 43 to 51.

Sources: S9 (rows 43 to 49) and S10 (rows 50 and 51). Every check uses only what the row
itself states. Arithmetic is exact (fractions) unless a tolerance is given.

What these checks are: small instances of stated identities, and recomputations of stated
constants. What they are not: checks of the sources' proofs. No lower bound, no "if and
only if" and no optimality statement of any row is tested here, and the sources' own
scripts (which need numpy and scipy) were not run.

The models are the sources' declared research models. None is canon.

Run from the repository root:

    /usr/bin/python3 -m unittest discover -s math/py/research -v
"""

import itertools
import math
import unittest
from fractions import Fraction as F


def quad(K, g, h=None):
    h = g if h is None else h
    return sum(g[i] * K[i][j] * h[j] for i in range(len(g)) for j in range(len(h)))


def v(alpha, K, g):
    """The log-empty law of row 30: v(g) = -alpha.g + g.K.g."""
    return -sum(a * x for a, x in zip(alpha, g)) + quad(K, g)


def inner(K, R):
    return sum(K[i][j] * R[i][j] for i in range(len(K)) for j in range(len(K)))


def outer(u, w):
    return [[a * b for b in w] for a in u]


K4 = [[F(1, 10), F(1, 20), F(0), F(1, 40)],
      [F(1, 20), F(1, 8), F(1, 16), F(0)],
      [F(0), F(1, 16), F(1, 5), F(1, 25)],
      [F(1, 40), F(0), F(1, 25), F(3, 20)]]
# Two nuisance vectors. Both satisfy alpha >= 2·K·1, as the model requires.
ALPHAS = [[F(1), F(3, 2), F(2), F(5, 4)], [F(7, 3), F(1), F(4), F(2, 3)]]
E = [[F(int(i == j)) for j in range(4)] for i in range(4)]


def scaled(c, g):
    return [c * x for x in g]


def added(g, h):
    return [a + b for a, b in zip(g, h)]


class TestRow43OneTargetCostsARank(unittest.TestCase):
    """Row 43, S9 Theorem A and its corollaries."""

    def test_alpha_is_admissible(self):
        for alpha in ALPHAS:
            for i in range(4):
                self.assertGreaterEqual(alpha[i], 2 * sum(K4[i]))

    def test_two_masks_read_one_nonnegative_atom_under_any_nuisance(self):
        for p in ([F(1, 2), F(0), F(1, 4), F(1, 8)], [F(1, 3), F(1, 3), F(1, 3), F(1, 3)]):
            readings = {v(alpha, K4, scaled(2, p)) - 2 * v(alpha, K4, p) for alpha in ALPHAS}
            self.assertEqual(readings, {2 * quad(K4, p)})

    def test_one_mask_alone_does_move_with_the_nuisance(self):
        p = [F(1, 2), F(0), F(1, 4), F(1, 8)]
        self.assertNotEqual(v(ALPHAS[0], K4, p), v(ALPHAS[1], K4, p))

    def test_claim_31_formulas_are_the_smallest_cases(self):
        ell = F(1, 2)
        for alpha in ALPHAS:
            for i in range(4):
                vi = v(alpha, K4, scaled(ell, E[i]))
                wi = v(alpha, K4, scaled(ell / 2, E[i]))
                self.assertEqual(2 * (vi - 2 * wi) / ell ** 2, K4[i][i])      # two masks
                for j in range(i + 1, 4):
                    vj = v(alpha, K4, scaled(ell, E[j]))
                    vij = v(alpha, K4, scaled(ell, added(E[i], E[j])))
                    self.assertEqual((vij - vi - vj) / (2 * ell ** 2), K4[i][j])  # three

    def test_a_signed_rank_one_term_is_three_nonnegative_atoms(self):
        u = [F(1, 2), F(-1, 3), F(0), F(2, 5)]
        plus = [max(x, F(0)) for x in u]
        minus = [max(-x, F(0)) for x in u]
        both = added(plus, minus)
        for i in range(4):
            for j in range(4):
                self.assertEqual(u[i] * u[j],
                                 2 * plus[i] * plus[j] + 2 * minus[i] * minus[j]
                                 - both[i] * both[j])
        # Three atoms at two masks each: six masks per unit of rank.

    def test_six_masks_read_the_second_moment_of_departure(self):
        x = [F(1, 10), F(3, 10), F(1, 2), F(7, 10)]          # heights on one meridian
        ones = [F(1)] * 4
        x2 = [t * t for t in x]
        half = scaled(F(1, 2), ones)
        masks = [scaled(F(1, 2), added(x2, ones)), scaled(F(1, 2), x2), half, x,
                 scaled(F(1, 2), x), ones]
        self.assertEqual(len({tuple(m) for m in masks}), 6)
        self.assertTrue(all(0 <= t <= 1 for m in masks for t in m))
        D2 = [[(x[i] - x[j]) ** 2 for j in range(4)] for i in range(4)]
        for alpha in ALPHAS:
            cross = 4 * (v(alpha, K4, masks[0]) - v(alpha, K4, masks[1]) - v(alpha, K4, half))
            xx = 2 * (v(alpha, K4, x) - 2 * v(alpha, K4, masks[4]))
            total = 2 * (v(alpha, K4, ones) - 2 * v(alpha, K4, half))
            self.assertEqual(cross - 2 * xx, inner(K4, D2))
            self.assertEqual(total, inner(K4, outer(ones, ones)))


class TestRow44PullBackThroughAMediation(unittest.TestCase):
    """Row 44, S9 Theorem B item 1."""

    M = [[F(1, 2), F(1, 4), F(0)], [F(1, 3), F(1, 3), F(1, 6)], [F(0), F(1, 5), F(3, 5)]]
    G = [F(1, 2), F(1, 3), F(1)]

    def pulled_back(self):
        return [sum(self.M[i][x] * self.G[x] for x in range(3)) for i in range(3)]

    def test_empty_probability_by_enumerating_every_fate(self):
        configuration = [0, 2, 2, 1]                       # bins of four opportunities
        fates = [0, 1, 2, None]                            # readout bin, or lost
        downstream = F(0)
        for outcome in itertools.product(fates, repeat=len(configuration)):
            p = F(1)
            for start, end in zip(configuration, outcome):
                if end is None:
                    p *= 1 - sum(self.M[start])
                else:
                    p *= self.M[start][end] * (1 - self.G[end])
            downstream += p
        mg = self.pulled_back()
        upstream = F(1)
        for start in configuration:
            upstream *= 1 - mg[start]
        self.assertEqual(downstream, upstream)

    def test_the_model_parameters_map_as_stated(self):
        K = [row[:3] for row in K4[:3]]
        alpha = [F(1), F(3, 2), F(2)]
        mt_alpha = [sum(self.M[i][x] * alpha[i] for i in range(3)) for x in range(3)]
        mt_k_m = [[sum(self.M[i][x] * K[i][j] * self.M[j][y] for i in range(3)
                       for j in range(3)) for y in range(3)] for x in range(3)]
        self.assertEqual(v(mt_alpha, mt_k_m, self.G), v(alpha, K, self.pulled_back()))


class TestRow45CoincidenceLaw(unittest.TestCase):
    """Row 45, S9 Theorem C item 1 and the equal-profile example."""

    @staticmethod
    def constants(q, rho, beta):
        gamma = 2 * q * (rho + 1 / rho - 2)
        kappa = gamma + 4 * q * (1 - rho)
        return gamma, kappa, beta / (beta + kappa)

    def test_the_stated_kernel_solves_the_chain_on_the_integers(self):
        for q, rho, beta in ((F(1), F(1, 2), F(1, 2)), (F(2), F(1, 3), F(5)),
                             (F(1, 3), F(3, 4), F(1, 20))):
            gamma, _, c = self.constants(q, rho, beta)

            def psi(m):
                return c * rho ** abs(m)

            # The difference of the two bins moves by +1 or -1 with weight 2q each; the pair
            # is lost with weight gamma; at difference 0 it is removed with weight beta.
            for m in range(-6, 7):
                moved = 2 * q * (psi(m + 1) + psi(m - 1))
                if m == 0:
                    self.assertEqual(psi(0), (moved + beta) / (4 * q + gamma + beta))
                else:
                    self.assertEqual(psi(m), moved / (4 * q + gamma))

    def test_three_configurations_with_one_profile_and_three_removals(self):
        q, gamma, beta = 1.0, 0.3, 0.5
        s = 2 + gamma / (2 * q)                            # rho + 1/rho
        rho = (s - math.sqrt(s * s - 4)) / 2
        self.assertTrue(0 < rho < 1)
        c = beta / (beta + gamma + 4 * q * (1 - rho))
        separations = {"{70,71},{73,74}": (1, 1), "{70,74},{71,73}": (4, 2),
                       "{70,73},{71,74}": (3, 3)}
        per_pair = [c * sum(rho ** m for m in pair) / 2 for pair in separations.values()]
        for got, stated in zip(per_pair, (0.164, 0.082, 0.076)):
            self.assertAlmostEqual(got, stated, places=3)
        # Every one of the three uses each of the bins 70, 71, 73, 74 exactly once.


def maximise(f, lo, hi, steps=200):
    for _ in range(steps):
        a, b = lo + (hi - lo) / 3, hi - (hi - lo) / 3
        if f(a) < f(b):
            lo = a
        else:
            hi = b
    return (lo + hi) / 2


class TestRow46WindowCostConstants(unittest.TestCase):
    """Row 46, S9 Theorem E: the stated constants, and one decomposition."""

    def test_c4_and_cl(self):
        t = maximise(lambda t: t ** 4 / math.expm1(t), 1.0, 10.0)
        c4 = t ** 4 / math.expm1(t)
        self.assertAlmostEqual(c4, 4.7798, places=4)
        self.assertAlmostEqual(4 * math.sqrt(c4), 8.745, places=3)
        xi = maximise(lambda x: x ** 4 / math.expm1(x / 2), 1.0, 20.0)
        self.assertAlmostEqual(xi ** 4 / math.expm1(xi / 2), 16 * c4, places=6)

    def test_cf_and_the_best_exposure(self):
        def spread(xi):
            return (0.5 * math.sqrt(math.expm1(2 * xi)) + math.sqrt(math.expm1(xi))) / xi ** 2

        xi = maximise(lambda x: -spread(x), 0.5, 6.0)
        self.assertAlmostEqual(xi, 2.3802, places=3)
        self.assertAlmostEqual(spread(xi), 1.5025, places=4)
        gap = (spread(xi) * 8.745) ** 2
        self.assertAlmostEqual(gap, 173, delta=1)
        self.assertAlmostEqual(math.sqrt(gap), 13, delta=0.2)

    def test_certified_constant(self):
        self.assertAlmostEqual(54 * math.exp(4) / 16, 184.27, places=2)
        x = maximise(lambda x: -math.exp(2 * x) / x ** 4, 0.5, 6.0)
        self.assertAlmostEqual(x, 2.0, places=4)

    def test_two_bin_decomposition_has_size_three_halves_a_squared(self):
        A = F(7, 3)
        alpha = [A / 2, A / 2]
        atoms = [(F(1), [F(1), F(1)]), (F(-1), [F(1), F(0)]), (F(-1), [F(0), F(1)])]
        total = [[sum(c * p[i] * p[j] for c, p in atoms) for j in range(2)] for i in range(2)]
        self.assertEqual(total, [[0, 1], [1, 0]])
        size = sum(abs(c) * sum(a * x for a, x in zip(alpha, p)) ** 2 for c, p in atoms)
        self.assertEqual(size, F(3, 2) * A ** 2)       # an upper bound on the norm


SUPPORT_K = [[F(0), F(1, 10), F(0), F(1, 30)],
             [F(1, 10), F(0), F(1, 20), F(0)],
             [F(0), F(1, 20), F(0), F(1, 8)],
             [F(1, 30), F(0), F(1, 8), F(0)]]
FIBRE_ALPHA = [F(1), F(1), F(2), F(1)]
# Three points t of the fiber of row 35: t >= 1 and K·t <= alpha/2.
FIBRE_POINTS = ([F(1)] * 4, [F(2), F(5, 4), F(3), F(1)], [F(9, 2), F(1), F(1), F(7)])


def pair_law_target(K, R, t):
    """<J, R> with J = D_t K D_t / (t.K.t)."""
    n = len(K)
    num = sum(t[i] * K[i][j] * R[i][j] * t[j] for i in range(n) for j in range(n))
    return num / quad(K, t)


class TestRow47WhatSurvivesUnknownEfficiencies(unittest.TestCase):
    """Row 47, S9 Proposition F."""

    def test_the_points_are_on_the_fiber(self):
        for t in FIBRE_POINTS:
            self.assertTrue(all(x >= 1 for x in t))
            for i in range(4):
                kt = sum(SUPPORT_K[i][j] * t[j] for j in range(4))
                self.assertLessEqual(kt, FIBRE_ALPHA[i] / 2)

    def test_a_target_constant_on_the_support_does_not_move(self):
        R = [[F(5) if SUPPORT_K[i][j] else F(i * 4 + j) for j in range(4)] for i in range(4)]
        values = {pair_law_target(SUPPORT_K, R, t) for t in FIBRE_POINTS}
        self.assertEqual(values, {F(5)})

    def test_squared_departure_moves(self):
        x = [F(1, 10), F(3, 10), F(1, 2), F(7, 10)]
        D2 = [[(x[i] - x[j]) ** 2 for j in range(4)] for i in range(4)]
        values = {pair_law_target(SUPPORT_K, D2, t) for t in FIBRE_POINTS}
        self.assertEqual(len(values), len(FIBRE_POINTS))


class TestRows48And49ABridgeReadThroughAcquisition(unittest.TestCase):
    """Rows 48 and 49, S9 Theorem G: two of the identities the statements rest on."""

    def test_a_pair_of_masks_reads_a_change_of_k_whatever_the_nuisance_does(self):
        delta = [[F(1, 50), F(-1, 100), F(0), F(0)], [F(-1, 100), F(0), F(1, 40), F(0)],
                 [F(0), F(1, 40), F(-1, 25), F(0)], [F(0), F(0), F(0), F(1, 60)]]
        written = [[K4[i][j] + delta[i][j] for j in range(4)] for i in range(4)]
        g = [F(1, 4), F(1, 2), F(1, 8), F(3, 8)]
        reference = v(ALPHAS[0], K4, scaled(2, g)) - 2 * v(ALPHAS[0], K4, g)
        after_write = v(ALPHAS[1], written, scaled(2, g)) - 2 * v(ALPHAS[1], written, g)
        self.assertEqual(after_write - reference, 2 * quad(delta, g))

    def test_a_balanced_contrast_is_fixed_on_the_efficiency_orbit(self):
        def odds(K):                                       # the four-cycle 0-1-2-3
            return K[0][1] * K[2][3] / (K[1][2] * K[0][3])

        base = odds(SUPPORT_K)
        for y, rate in (([F(2), F(1, 3), F(5), F(7, 4)], F(3)),
                        ([F(1, 9), F(4), F(1), F(2, 5)], F(1, 6))):
            moved = [[rate * y[i] * SUPPORT_K[i][j] * y[j] for j in range(4)] for i in range(4)]
            self.assertNotEqual(moved, SUPPORT_K)
            self.assertEqual(odds(moved), base)

    def test_a_change_off_the_orbit_moves_it(self):
        moved = [row[:] for row in SUPPORT_K]
        moved[0][1] = moved[1][0] = F(1, 5)
        self.assertNotEqual(moved[0][1] * moved[2][3] / (moved[1][2] * moved[0][3]),
                            SUPPORT_K[0][1] * SUPPORT_K[2][3]
                            / (SUPPORT_K[1][2] * SUPPORT_K[0][3]))


def density(b1, b2, a, theta):
    """(1/2π)(1 + b1·cos(θ − a) + b2·cos(3θ + a))."""
    return (1 + b1 * math.cos(theta - a) + b2 * math.cos(3 * theta + a)) / (2 * math.pi)


def contrast(b1, b2, a, phi):
    """Half-circle mass of [φ, φ + π) minus one half, in closed form."""
    return -(b1 / math.pi) * math.sin(phi - a) - (b2 / (3 * math.pi)) * math.sin(3 * phi + a)


def contrast_by_quadrature(b1, b2, a, phi, n=20000):
    h = math.pi / n
    return sum(density(b1, b2, a, phi + (k + 0.5) * h) for k in range(n)) * h - 0.5


def design_value(b1, b2, a, count, psi):
    """Mean squared contrast over `count` orientations spaced π/count, measure turned by ψ."""
    return sum(contrast(b1, b2, a, j * math.pi / count - psi) ** 2
               for j in range(count)) / count


PHASES = [k * 0.37 for k in range(12)]


class TestRow50OrientationDesigns(unittest.TestCase):
    """Row 50, S10 Theorem 1."""

    def test_closed_form_contrast_agrees_with_quadrature(self):
        for b1, b2, a in ((0.5, 0.0, 0.0), (0.25, 0.25, 0.0), (0.2, 0.6, 1.1)):
            for phi in (0.0, 0.4, math.pi / 2, 2.9, 5.0):
                self.assertAlmostEqual(contrast(b1, b2, a, phi),
                                       contrast_by_quadrature(b1, b2, a, phi), places=7)

    def test_enough_equally_spaced_orientations_give_the_common_value(self):
        b1 = b2 = 0.25                                     # harmonics 1 and 3, both below 4
        common = (2 / math.pi ** 2) * ((b1 / 2) ** 2 + (b2 / 2) ** 2 / 9)
        for psi in PHASES:
            self.assertAlmostEqual(design_value(b1, b2, 0.0, 4, psi), common, places=14)

    def test_two_orientations_are_not_enough_for_harmonics_one_and_three(self):
        values = [design_value(0.25, 0.25, 0.0, 2, psi) for psi in PHASES]
        self.assertGreater(max(values) - min(values), 1e-4)
        first_only = [design_value(0.5, 0.0, 0.0, 2, psi) for psi in PHASES]
        self.assertAlmostEqual(max(first_only) - min(first_only), 0.0, places=14)

    def test_one_orientation_depends_on_the_phase_even_for_the_first_harmonic(self):
        values = [design_value(0.5, 0.0, 0.0, 1, psi) for psi in PHASES]
        self.assertGreater(max(values) - min(values), 1e-3)

    def test_two_orthogonal_orientations_read_one_half_on_a_positive_density(self):
        for a in (0.0, 0.7, 2.0, -1.3):
            self.assertGreater(min(density(0.2, 0.6, a, k * 0.001) for k in range(6284)), 0)
            self.assertAlmostEqual(contrast_by_quadrature(0.2, 0.6, a, 0.0), 0.0, places=7)
            self.assertAlmostEqual(contrast_by_quadrature(0.2, 0.6, a, math.pi / 2), 0.0,
                                   places=7)
            self.assertAlmostEqual(design_value(0.2, 0.6, a, 2, 0.0), 0.0, places=14)
        mean = (2 / math.pi ** 2) * (0.1 ** 2 + 0.3 ** 2 / 9)
        self.assertAlmostEqual(mean, 0.04 / math.pi ** 2, places=15)
        self.assertGreater(mean, 0)


class TestRow51HalfBallMap(unittest.TestCase):
    """Row 51, S10 Theorem 3 and Corollary 3.2."""

    CELLS = [(F(1), F(0)), (F(3, 4), F(1, 2)), (F(1, 2), F(7, 8)), (F(9, 10), F(1, 5)),
             (F(1, 4), F(3, 4))]                           # (r, h); the last has r = D

    def test_image_has_norm_r_axial_coordinate_d_and_ratio_j(self):
        for r, h in self.CELLS:
            D = 1 - h
            self.assertTrue(0 < D <= r <= 1)
            y_perp_squared, y3 = r * r - D * D, D
            self.assertGreaterEqual(y_perp_squared, 0)
            self.assertEqual(y_perp_squared + y3 * y3, r * r)
            self.assertEqual(y3 / r, (1 - h) / r)          # J_3D of canon/geometry.md 6.5
            self.assertEqual(y_perp_squared == 0, r == D)  # on Γ the image is on the axis

    def test_volume_element_is_carried_to_the_cylindrical_one(self):
        # y_perp·dy_perp = r·dr at fixed D: compare the two by a central difference.
        for r, D in ((0.75, 0.5), (0.9, 0.2), (0.4, 0.3)):
            step = 1e-6
            dy = (math.sqrt((r + step) ** 2 - D * D) - math.sqrt((r - step) ** 2 - D * D)) / (2 * step)
            self.assertAlmostEqual(math.sqrt(r * r - D * D) * dy, r, places=6)

    def test_volumes(self):
        n = 2000                                           # ∫∫ r dr dD over 0 < D < r <= 1
        cell_half_section = sum((1 - ((k + 0.5) / n) ** 2) / 2 for k in range(n)) / n
        self.assertAlmostEqual(2 * math.pi * cell_half_section, 2 * math.pi / 3, places=6)
        self.assertAlmostEqual((4 * math.pi / 3) / 2, 2 * math.pi / 3, places=15)

    def test_divergence_constant(self):
        n = 200000
        integral = sum(2 * x * math.log(2 * x) for x in ((k + 0.5) / n for k in range(n))) / n
        self.assertAlmostEqual(integral, math.log(2) - 0.5, places=8)
        self.assertAlmostEqual((math.log(2) - 0.5) / math.log(2), 0.2787, places=4)
        self.assertAlmostEqual(sum(2 * (k + 0.5) / n for k in range(n)) / n, 1.0, places=12)

    def test_norm_equals_r_only_when_height_equals_base_radius(self):
        r, h = F(3, 4), F(1, 2)
        for r0, H0 in ((F(1), F(1)), (F(2), F(2)), (F(1), F(2)), (F(3), F(1))):
            hh = h * H0                                    # the same relative height
            profile = r0 * (1 - hh / H0)
            rr = profile + (r0 - profile) * r              # a radius between profile and r0
            norm_squared = (rr * rr - profile * profile) + (H0 - hh) ** 2
            self.assertEqual(norm_squared,
                             rr * rr + (H0 - hh) ** 2 * (1 - r0 * r0 / (H0 * H0)))
            self.assertEqual(norm_squared == rr * rr, H0 == r0)


if __name__ == "__main__":
    unittest.main()

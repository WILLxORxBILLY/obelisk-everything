"""Checks of four more entries of SOURCE_MAP.md. RESEARCH, NOT CANON.

Nothing in this file supports, extends or amends a canonical statement. Every check sits
inside the model its source declares.

Scope, by the same rule as test_source_map_arithmetic.py: only entries whose model is stated
in full inside SOURCE_MAP.md, so that no external source file is read.

* Section 4, claim 7 (class: No-go), with section 5, correction A3: the half-circle null
  space, on finite atomic signed measures.
* Section 4, claim 12 (class: Conditional): the readout attenuation a = prod(1 - 2 e_i).
  The example n = 429 is not checked; SOURCE_MAP.md does not give its inputs.
* Section 5, correction A2: additivity of a normalizer on a sparse set of gap values.
* Section 5, correction A7: the relation between departure and distance to the cone.

Run from the repository root:

    /usr/bin/python3 -m unittest discover -s math/py/research -v
"""

import itertools
import math
import random
import unittest
from fractions import Fraction as F

HALF = F(1, 2)


# --- claim 7 and A3: angles are fractions of a full turn, in [0, 1) ----------------------


def mass_of_arc(measure, phi, kind="half-open"):
    """ν of the half circle starting at phi. `measure` maps an angle (in turns) to a weight.

    half-open: [phi, phi + 1/2).  closed: [phi, phi + 1/2].  open: (phi, phi + 1/2).
    """
    total = F(0)
    for angle, weight in measure.items():
        offset = (angle - phi) % 1
        if kind == "half-open":
            inside = offset < HALF
        elif kind == "closed":
            inside = offset <= HALF
        elif kind == "open":
            inside = 0 < offset < HALF
        else:
            raise ValueError(kind)
        if inside:
            total += weight
    return total


def deciding_orientations(measure):
    """Orientations that decide the count at every orientation.

    The count is constant between consecutive points of the set {angle, angle - 1/2}, so
    those points and one point between each consecutive pair cover every case.
    """
    breaks = sorted({a % 1 for a in measure} | {(a - HALF) % 1 for a in measure})
    if not breaks:
        return [F(0)]
    between = [(x + y) / 2 for x, y in zip(breaks, breaks[1:])]
    between.append(((breaks[-1] + breaks[0] + 1) / 2) % 1)
    return breaks + between


def vanishes_at_every_orientation(measure, kind="half-open"):
    return all(mass_of_arc(measure, phi, kind) == 0 for phi in deciding_orientations(measure))


def is_invariant_under_half_turn(measure):
    rotated = {}
    for angle, weight in measure.items():
        key = (angle + HALF) % 1
        rotated[key] = rotated.get(key, F(0)) + weight
    clean = lambda m: {a: w for a, w in m.items() if w != 0}
    return clean(rotated) == clean(dict(measure))


def total_mass(measure):
    return sum(measure.values(), F(0))


class TestClaim7HalfCircleNullSpace(unittest.TestCase):
    """SOURCE_MAP section 4, claim 7. Class: No-go. Half-open arcs, atoms allowed."""

    def test_equivalence_on_every_small_integer_measure_on_six_atoms(self):
        angles = [F(k, 6) for k in range(6)]
        in_null_space = 0
        for weights in itertools.product((-1, 0, 1), repeat=6):
            measure = {a: F(w) for a, w in zip(angles, weights) if w}
            vanishes = vanishes_at_every_orientation(measure)
            expected = total_mass(measure) == 0 and is_invariant_under_half_turn(measure)
            self.assertEqual(vanishes, expected, measure)
            in_null_space += vanishes
        self.assertEqual(in_null_space, 7)        # w0 = w3, w1 = w4, w2 = w5, sum zero

    def test_random_invariant_zero_mass_measures_vanish(self):
        rng = random.Random(7)
        for _ in range(50):
            base = {}
            for _ in range(rng.randint(1, 5)):
                angle = F(rng.randint(0, 499), 1000)          # in [0, 1/2)
                base[angle] = base.get(angle, F(0)) + F(rng.randint(-9, 9), 4)
            angles = sorted(base)
            base[angles[0]] -= sum(base.values(), F(0))        # make the half-mass zero
            measure = {}
            for angle, weight in base.items():                 # copy to the opposite angle
                measure[angle] = weight
                measure[angle + HALF] = weight
            self.assertEqual(total_mass(measure), 0)
            self.assertTrue(is_invariant_under_half_turn(measure))
            self.assertTrue(vanishes_at_every_orientation(measure))

    def test_each_condition_alone_is_not_enough(self):
        zero_mass_not_invariant = {F(0): F(1), F(1, 4): F(-1)}
        invariant_not_zero_mass = {F(0): F(1), HALF: F(1)}
        self.assertEqual(total_mass(zero_mass_not_invariant), 0)
        self.assertFalse(is_invariant_under_half_turn(zero_mass_not_invariant))
        self.assertFalse(vanishes_at_every_orientation(zero_mass_not_invariant))
        self.assertTrue(is_invariant_under_half_turn(invariant_not_zero_mass))
        self.assertNotEqual(total_mass(invariant_not_zero_mass), 0)
        self.assertFalse(vanishes_at_every_orientation(invariant_not_zero_mass))

    def test_degenerate_cases(self):
        self.assertTrue(vanishes_at_every_orientation({}))             # the zero measure
        self.assertFalse(vanishes_at_every_orientation({F(1, 3): F(1)}))   # one atom


class TestCorrectionA3ArcConvention(unittest.TestCase):
    """SOURCE_MAP section 5, A3: closed arcs can count both endpoint atoms, open arcs
    neither. The null-space statement needs half-open arcs."""

    MEASURE = {F(0): F(1), F(1, 4): F(-1), HALF: F(1), F(3, 4): F(-1)}

    def test_the_example_is_in_the_null_space_for_half_open_arcs(self):
        self.assertEqual(total_mass(self.MEASURE), 0)
        self.assertTrue(is_invariant_under_half_turn(self.MEASURE))
        self.assertTrue(vanishes_at_every_orientation(self.MEASURE, "half-open"))

    def test_a_closed_arc_counts_both_endpoint_atoms(self):
        self.assertEqual(mass_of_arc(self.MEASURE, F(0), "closed"), 1)     # 0, 1/4 and 1/2
        self.assertFalse(vanishes_at_every_orientation(self.MEASURE, "closed"))

    def test_an_open_arc_counts_neither_endpoint_atom(self):
        self.assertEqual(mass_of_arc(self.MEASURE, F(0), "open"), -1)      # 1/4 only
        self.assertFalse(vanishes_at_every_orientation(self.MEASURE, "open"))

    def test_the_three_conventions_agree_away_from_the_atoms(self):
        phi = F(1, 8)
        values = {mass_of_arc(self.MEASURE, phi, kind) for kind in ("half-open", "closed", "open")}
        self.assertEqual(values, {F(0)})


# --- claim 12: readout attenuation -------------------------------------------------------


def attenuation(errors):
    a = F(1)
    for e in errors:
        if not 0 <= e <= 1:
            raise ValueError("an error rate must be in [0, 1], got %r" % (e,))
        a *= 1 - 2 * e
    return a


def expected_product(law):
    """E[product of signs] for a law on {-1, 1}^m given as {tuple: probability}."""
    return sum(p * math.prod(x) for x, p in law.items())


def observed_law(law, errors):
    """Each sign is flipped independently with its own probability."""
    m = len(errors)
    out = {}
    for x, p in law.items():
        for flips in itertools.product((1, -1), repeat=m):
            q = p
            for flip, e in zip(flips, errors):
                q *= e if flip == -1 else 1 - e
            y = tuple(a * b for a, b in zip(x, flips))
            out[y] = out.get(y, F(0)) + q
    return out


def sufficient_n(a, theta_min, delta):
    """The bound of claim 12: n >= (8 / (a² θ_min²)) · log(2/δ). Needs a > 0."""
    if not a > 0:
        raise ValueError("the bound assumes a > 0")
    return 8 / (float(a) ** 2 * float(theta_min) ** 2) * math.log(2 / delta)


class TestClaim12ReadoutAttenuation(unittest.TestCase):
    """SOURCE_MAP section 4, claim 12. Class: Conditional.

    Model, as stated there: independent sign-readout errors e_i; the product statistic is
    attenuated by a = prod(1 - 2 e_i).
    """

    def random_law(self, rng, m):
        weights = [F(rng.randint(0, 9)) for _ in range(2 ** m)]
        weights[0] += 1
        total = sum(weights)
        return {x: w / total for x, w in zip(itertools.product((1, -1), repeat=m), weights)}

    def test_expected_product_is_attenuated_by_a_for_every_law(self):
        rng = random.Random(12)
        for m in (1, 2, 3, 4):
            for _ in range(10):
                law = self.random_law(rng, m)
                errors = [F(rng.randint(0, 10), 10) for _ in range(m)]
                observed = observed_law(law, errors)
                self.assertEqual(sum(observed.values()), 1)
                self.assertEqual(expected_product(observed),
                                 attenuation(errors) * expected_product(law))

    def test_attenuation_is_exponential_in_the_order_at_a_fixed_error_rate(self):
        e = F(1, 10)
        for m in range(1, 12):
            self.assertEqual(attenuation([e] * m), (1 - 2 * e) ** m)
        ratio = sufficient_n(attenuation([e] * 6), 0.5, 0.05) / \
            sufficient_n(attenuation([e] * 5), 0.5, 0.05)
        self.assertAlmostEqual(ratio, float(1 - 2 * e) ** -2, places=9)

    def test_boundary_no_readout_error(self):
        self.assertEqual(attenuation([F(0)] * 5), 1)

    def test_degenerate_one_fair_readout_erases_the_statistic(self):
        errors = [F(1, 10), HALF, F(1, 10)]
        self.assertEqual(attenuation(errors), 0)
        law = {(1, 1, 1): F(1)}                              # the product is always +1
        self.assertEqual(expected_product(observed_law(law, errors)), 0)
        with self.assertRaises(ValueError):                  # the bound assumes a > 0
            sufficient_n(attenuation(errors), 0.5, 0.05)

    def test_error_rates_above_one_half_reverse_the_sign(self):
        self.assertLess(attenuation([F(3, 4)]), 0)
        self.assertGreater(attenuation([F(3, 4), F(3, 4)]), 0)

    def test_invalid_error_rates(self):
        for bad in (F(-1, 10), F(11, 10)):
            with self.assertRaises(ValueError):
                attenuation([bad])


# --- A2: additivity of a normalizer ------------------------------------------------------


def n_rational(x):
    """x / (1 + |x|): strictly increasing on the rationals, n(0) = 0, values in (-1, 1)."""
    x = F(x)
    return x / (1 + abs(x))


def additive_on(normalizer, gap_values):
    """n(g0 - g1) + n(g1 - g2) = n(g0 - g2) for every triple of the given gap values."""
    return all(normalizer(g0 - g1) + normalizer(g1 - g2) == normalizer(g0 - g2)
               for g0 in gap_values for g1 in gap_values for g2 in gap_values)


class TestCorrectionA2Additivity(unittest.TestCase):
    """SOURCE_MAP section 5, A2: linearity is forced only when every triple of an interval
    of gap values is permitted; sparse attainable sets do not force it; for a linear choice
    on gaps up to M, k·M < 1 strictly."""

    def test_the_normalizer_is_not_linear(self):
        self.assertNotEqual(n_rational(2), 2 * n_rational(1))

    def test_a_sparse_set_of_gap_values_does_not_force_linearity(self):
        self.assertTrue(additive_on(n_rational, [F(0), F(1)]))
        self.assertTrue(additive_on(n_rational, [F(3), F(5)]))    # any two values

    def test_three_equally_spaced_values_already_break_additivity_for_it(self):
        self.assertFalse(additive_on(n_rational, [F(0), F(1, 2), F(1)]))
        self.assertEqual(n_rational(F(1, 2)) + n_rational(F(1, 2)), F(2, 3))
        self.assertEqual(n_rational(1), F(1, 2))

    def test_a_linear_reading_is_additive_on_any_set(self):
        k = F(1, 5)                                               # M = 4, so k·M = 4/5 < 1
        values = [F(j, 3) for j in range(0, 13)]                  # gaps in [0, 4]
        self.assertTrue(additive_on(lambda x: k * x, values))
        self.assertTrue(all(-1 < k * (a - b) < 1 for a in values for b in values))

    def test_k_times_m_must_be_strictly_below_one(self):
        m = F(4)
        self.assertEqual(F(1, 4) * (m - 0), 1)                    # k = 1/M reaches 1
        self.assertLess(F(1, 4) * (m - F(1, 10 ** 9)), 1)
        self.assertGreater(F(1, 3) * m, 1)                        # k > 1/M leaves the range


# --- A7: departure and distance to the cone ----------------------------------------------


def distance_to_segment(p, a, b):
    (px, py), (ax, ay), (bx, by) = p, a, b
    dx, dy = bx - ax, by - ay
    t = ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)
    t = max(0.0, min(1.0, t))
    return math.hypot(px - (ax + t * dx), py - (ay + t * dy))


def distance_to_cone(r, h):
    """Euclidean distance from (r, θ, h) to the solid cone C.

    C is a solid of revolution and its half-section at angle θ is the triangle with corners
    (0, 0), (1, 0), (0, 1) in the (r, h) plane. For r >= 0 the nearest point of C lies in the
    same half-plane, so the distance is the planar distance to that triangle.
    """
    r, h = float(r), float(h)
    if h >= 0 and r >= 0 and r + h <= 1:
        return 0.0
    corners = [(0.0, 0.0), (1.0, 0.0), (0.0, 1.0)]
    return min(distance_to_segment((r, h), corners[i], corners[(i + 1) % 3]) for i in range(3))


class TestCorrectionA7DepartureAndDistance(unittest.TestCase):
    """SOURCE_MAP section 5, A7: d = sqrt(2)·dist(P, C) on canonical cells; it fails at
    r = 2, h = 0; within the cell domain {d <= c} is the dilate (1 + c)·C cut down to the
    cell domain."""

    GRID = [(F(i, 16), F(j, 16)) for i in range(0, 49) for j in range(0, 16)]   # r<=3, h<1

    @staticmethod
    def is_cell(r, h):
        return 0 <= h < 1 and 1 - h <= r <= 1            # canon/geometry.md 4.4

    @staticmethod
    def is_exterior_site(r, h):
        return 0 <= h < 1 and r >= 1 - h                 # canon/geometry.md 3.1

    def test_formula_holds_on_every_cell(self):
        cells = [(r, h) for r, h in self.GRID if self.is_cell(r, h)]
        self.assertGreater(len(cells), 100)
        for r, h in cells:
            d = r + h - 1
            self.assertAlmostEqual(math.sqrt(2) * distance_to_cone(r, h), float(d), places=12)

    def test_formula_fails_at_r_2_h_0(self):
        d = 2 + 0 - 1
        self.assertEqual(d, 1)
        self.assertAlmostEqual(distance_to_cone(2, 0), 1.0, places=12)     # nearest: the rim
        self.assertNotAlmostEqual(math.sqrt(2) * distance_to_cone(2, 0), d, places=3)

    def test_where_the_formula_holds_among_exterior_sites(self):
        # Exact exterior-site condition documented in SOURCE_MAP.md section 5, A7: holds
        # exactly when h >= r - 1. Every cell satisfies that, and so do some exterior
        # sites that are not cells, such as (6/5, theta, 1/2).
        holds_off_cells = 0
        for r, h in self.GRID:
            if self.is_exterior_site(r, h):
                d = float(r + h - 1)
                holds = abs(math.sqrt(2) * distance_to_cone(r, h) - d) < 1e-9
                self.assertEqual(holds, h >= r - 1, (r, h))
                holds_off_cells += holds and not self.is_cell(r, h)
        self.assertGreater(holds_off_cells, 0)
        r, h = F(6, 5), F(1, 2)
        self.assertFalse(self.is_cell(r, h))
        self.assertAlmostEqual(math.sqrt(2) * distance_to_cone(r, h), float(r + h - 1),
                               places=12)

    def test_sublevel_set_is_the_dilate_cut_down_to_the_cell_domain(self):
        for c in (F(0), F(1, 4), F(1, 2), F(1)):
            for r, h in self.GRID:
                in_dilate = 0 <= h <= 1 + c and 0 <= r <= (1 + c) - h     # (1 + c)·C
                if self.is_cell(r, h):
                    self.assertEqual(r + h - 1 <= c, in_dilate)
            # The dilate itself holds points that are not cells, so it is not {d <= c}.
            if c > 0:
                self.assertFalse(self.is_cell(1 + c, 0))                  # r > 1
                self.assertFalse(self.is_cell(F(1, 4), F(1, 4)))          # interior of C

    def test_boundary_d_zero_is_distance_zero(self):
        for h in (F(0), F(1, 2), F(15, 16)):
            self.assertEqual(distance_to_cone(1 - h, h), 0.0)


if __name__ == "__main__":
    unittest.main()

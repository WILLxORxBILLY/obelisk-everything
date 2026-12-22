"""Reference definitions from canon/measurement.md, for the tests in this folder.

Implemented: enclosing regions and their requirements (3.1, 3.2), the gap G (3.4), L1 and
the candidate L2_ext (4.1, 5.3), the forward difference, D_G and R_G (8.1, 8.2, 8.4),
V_product (9.2), and the reading-validity categories for a two-endpoint comparison and for
an instantaneous reading (4.4, 10.1 to 10.7).

What is a modelling choice of this file and not a statement of canon:

* Regions. Canon leaves the drawing rule for S unspecified. `Region` can represent only
  solids of revolution `0 <= r <= R(h)` with R piecewise linear in h, plus finitely many
  isolated points. Every such set is measurable, so requirement 3 of measurement 3.2 cannot
  fail here. Volumes are exact rational multiples of pi.
* Time. Canon chooses neither discrete nor continuous time (state 1.2). Operativity is
  recorded here at finitely many moments, and "over [t', t]" means every recorded moment in
  that closed span.
* Whether a reading requires operativity is passed in (`requires_operativity`). Canon leaves
  it to the candidate (measurement 10.2, item 4).

Three kinds of input are kept apart.

1. Invalid. Values that are not what the definition takes: L1 outside {0, 1}, L2_ext outside
   [0, 1] or inconsistent with L1, moments that cannot be ordered, a region that fails
   measurement 3.2 passed to `gap_over_pi`. These raise `InvalidInputError`.
2. Not evaluable. Well-formed inputs for which canon says no numerical reading exists. The
   evaluators return a `Reading` with value `None` and the set of every reason that applies
   (measurement 10.3 to 10.6). No reason is ranked above another (10.8).
3. Boundary. A valid reading that happens to equal zero (10.7), S = C, L2_ext = 1.

Python stdlib only.
"""

import math
from fractions import Fraction
from numbers import Real

VOL_CONE_OVER_PI = Fraction(1, 3)      # measurement 3.3


class InvalidInputError(ValueError):
    """The values are not what the definition takes."""


# --- measurement 3.1 to 3.4: enclosing regions and the gap -------------------------------


class Region(object):
    """A solid of revolution with piecewise linear outer radius, plus isolated points.

    `pieces` is a list of (lo, hi, a, b): for lo <= h <= hi the region holds 0 <= r <= a + b*h.
    A radius of `math.inf` (with b = 0) stands for an unbounded piece. `points` is a list of
    (r, h) pairs, each a single isolated location; they carry no volume.
    """

    def __init__(self, pieces, points=()):
        self.pieces = [(Fraction(lo), Fraction(hi), a, b) for lo, hi, a, b in pieces]
        self.points = [(Fraction(r), Fraction(h)) for r, h in points]
        for lo, hi, a, b in self.pieces:
            if not lo <= hi:
                raise InvalidInputError("a piece needs lo <= hi")
        self.pieces.sort(key=lambda piece: piece[0])
        for first, second in zip(self.pieces, self.pieces[1:]):
            if first[1] > second[0]:
                raise InvalidInputError("pieces must not overlap in height")

    def radius(self, h):
        """The outer radius at height h, or None where no piece covers h."""
        best = None
        for lo, hi, a, b in self.pieces:
            if lo <= h <= hi:
                r = a + b * h
                best = r if best is None else max(best, r)
        return best

    def contains(self, r, h):
        if (Fraction(r), Fraction(h)) in self.points:
            return True
        outer = self.radius(h)
        return outer is not None and 0 <= r <= outer

    def height_range(self):
        heights = [x for lo, hi, _, _ in self.pieces for x in (lo, hi)]
        heights += [h for _, h in self.points]
        return (min(heights), max(heights))

    def volume_over_pi(self):
        """Volume / pi, exact. `math.inf` when a piece is unbounded."""
        total = Fraction(0)
        for lo, hi, a, b in self.pieces:
            if a == math.inf:
                if hi > lo:
                    return math.inf
                continue
            a, b = Fraction(a), Fraction(b)
            # integral of (a + b h)^2 over [lo, hi]
            total += (a * a * (hi - lo) + a * b * (hi ** 2 - lo ** 2)
                      + b * b * (hi ** 3 - lo ** 3) / 3)
        return total

    def contains_cone(self):
        """C ⊆ S. With linear pieces it is enough to check the ends of each piece."""
        covered = Fraction(0)                 # heights [0, covered] are covered so far
        for lo, hi, a, b in self.pieces:      # sorted by lo, not overlapping
            if lo <= covered:
                covered = max(covered, hi)
        if covered < 1:
            return False                      # some height of C has no piece
        for lo, hi, a, b in self.pieces:
            lo_c, hi_c = max(lo, Fraction(0)), min(hi, Fraction(1))
            if lo_c > hi_c:
                continue                      # the piece lies outside 0 <= h <= 1
            for h in (lo_c, hi_c):
                if a + b * h < 1 - h:
                    return False
        return True


def failed_requirements(region):
    """The items of measurement 3.2 that the region fails, as a sorted list of 1, 2, 4.

    Item 3 (measurability) cannot fail for a `Region`.
    """
    failed = []
    if not region.contains_cone():
        failed.append(1)
    lo, hi = region.height_range()
    if lo < 0 or hi > 1:
        failed.append(2)
    if region.volume_over_pi() == math.inf:
        failed.append(4)
    return failed


def is_enclosing_region(region):
    return not failed_requirements(region)


def gap_over_pi(region):
    """G / pi = vol(S)/pi - 1/3 for an enclosing region (measurement 3.4)."""
    failed = failed_requirements(region)
    if failed:
        raise InvalidInputError("not an enclosing region: fails measurement 3.2 item(s) %r"
                                % (failed,))
    return region.volume_over_pi() - VOL_CONE_OVER_PI


CONE = Region([(0, 1, 1, -1)])              # C itself: r <= 1 - h
ENVELOPE = Region([(0, 1, 1, 0)])           # the unit cylinder of geometry 5.3


def cylinder(radius):
    return Region([(0, 1, radius, 0)])


# --- measurement 4.1, 5.3: L1 and the candidate L2_ext ------------------------------------


def check_l1(l1):
    """L1 is 0 or 1 (measurement 4.1)."""
    if isinstance(l1, bool) or l1 not in (0, 1):
        raise InvalidInputError("L1 must be 0 or 1, got %r" % (l1,))
    return l1


def check_l2_ext(l1, l2_ext):
    """The candidate L2_ext: in [0, 1], and positive exactly when L1 = 1 (measurement 5.3)."""
    check_l1(l1)
    if isinstance(l2_ext, bool) or not isinstance(l2_ext, Real) or not math.isfinite(l2_ext):
        raise InvalidInputError("L2_ext must be a finite real number, got %r" % (l2_ext,))
    if not (0 <= l2_ext <= 1):
        raise InvalidInputError("L2_ext must be in [0, 1], got %r" % (l2_ext,))
    if (l2_ext > 0) != (l1 == 1):
        raise InvalidInputError("L2_ext > 0 must hold exactly when L1 = 1, got L1=%r, "
                                "L2_ext=%r" % (l1, l2_ext))
    return l2_ext


# --- measurement 8, 9: temporal comparisons and the product -------------------------------


def forward_difference(q_early, q_late):
    """ΔQ(t', t) = Q(t) - Q(t') (measurement 8.1)."""
    return q_late - q_early


def d_g(g_early, g_late):
    """D_G(t', t) = G(t') - G(t) (measurement 8.2)."""
    return g_early - g_late


def rational_normalizer(x):
    """n(x) = x / (1 + |x|): defined on all rationals, strictly increasing, n(0) = 0, values
    strictly between -1 and 1. One admissible normalizer; canon does not fix the choice."""
    x = Fraction(x)
    return x / (1 + abs(x))


def r_g(normalizer, g_early, g_late):
    """R_G(t', t) = n(D_G(t', t)) (measurement 8.4)."""
    return normalizer(d_g(g_early, g_late))


def v_product(l2, l3):
    """V_product = L2 × L3 (measurement 9.2)."""
    return l2 * l3


# --- measurement 10: reading validity -----------------------------------------------------

ABSENT = "Absent"                                             # 10.3
INOPERATIVE = "Inoperative"                                   # 10.4
MALFORMED_DOMAIN = "Underspecified: malformed domain"         # 10.5
MISSING_DATA = "Underspecified: missing data"                 # 10.5
UNSIGNED = "Unsigned"                                         # 10.6

UNDERSPECIFIED = frozenset([MALFORMED_DOMAIN, MISSING_DATA])


class Reading(object):
    """Either a numerical value, or no value and every reason that applies."""

    __slots__ = ("value", "reasons")

    def __init__(self, value, reasons):
        reasons = frozenset(reasons)
        if (value is None) == (not reasons):
            raise AssertionError("a reading has a value or at least one reason, never both")
        object.__setattr__(self, "value", value)
        object.__setattr__(self, "reasons", reasons)

    def __setattr__(self, name, value):
        raise AttributeError("Reading is immutable")

    @property
    def evaluable(self):
        return self.value is not None

    def __repr__(self):
        return "Reading(value=%r, reasons=%r)" % (self.value, sorted(self.reasons))


def _before(t_early, t_late):
    try:
        return bool(t_early < t_late)
    except TypeError:
        raise InvalidInputError("moments cannot be ordered: %r, %r" % (t_early, t_late))


def evaluate_r_g(a_supplied, t_early, t_late, gaps, l1_record, normalizer,
                 requires_operativity=True):
    """The candidate R_G(t', t) = n(G(t') - G(t)) with its applicability conditions.

    `gaps` maps a moment to its gap value. `l1_record` maps a moment to L1 at that moment.
    Returns a `Reading`. Every reason that applies is reported.
    """
    reasons = set()
    for value in l1_record.values():
        check_l1(value)

    if not a_supplied:
        reasons.add(ABSENT)                                    # 10.3

    ordered = _before(t_early, t_late)
    if not ordered:
        reasons.add(MALFORMED_DOMAIN)                          # 10.2 item 1; 10.5

    endpoints_known = t_early in gaps and t_late in gaps
    if not endpoints_known:
        reasons.add(MISSING_DATA)                              # 10.2 item 2; 10.5
        reasons.add(UNSIGNED)                                  # 10.6
    if normalizer is None:
        reasons.add(MISSING_DATA)                              # 10.2 item 3; 10.5

    if a_supplied and requires_operativity:                    # 10.2 item 4; 4.4
        if t_early not in l1_record or t_late not in l1_record:
            reasons.add(MISSING_DATA)
        span = [s for s in l1_record if _in_closed_span(t_early, s, t_late)]
        if any(l1_record[s] == 0 for s in span):
            reasons.add(INOPERATIVE)                           # 10.4

    if reasons:
        return Reading(None, reasons)
    return Reading(r_g(normalizer, gaps[t_early], gaps[t_late]), ())


def _in_closed_span(t_early, s, t_late):
    try:
        return bool(t_early <= s <= t_late)
    except TypeError:
        raise InvalidInputError("moments cannot be ordered: %r, %r, %r" % (t_early, s, t_late))


def evaluate_instant(a_supplied, value, l1_now, requires_operativity):
    """An instantaneous reading: one instance, no window (measurement 4.4, 10.1).

    `value` is the numerical quantity at that instance, or None when it is unavailable.
    """
    reasons = set()
    check_l1(l1_now)
    if not a_supplied:
        reasons.add(ABSENT)
    if value is None:
        reasons.add(MISSING_DATA)
    if a_supplied and requires_operativity and l1_now == 0:
        reasons.add(INOPERATIVE)
    if reasons:
        return Reading(None, reasons)
    return Reading(value, ())

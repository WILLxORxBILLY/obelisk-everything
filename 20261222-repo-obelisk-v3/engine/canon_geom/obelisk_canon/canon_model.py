"""Reference definitions from canon/geometry.md, for the tests in this folder.

Only definitions are implemented here: the coordinates (1.2), the cone and its parts (2.1,
2.2), exterior sites (3.1), interior points (3.3), setpoints (4.1), two-setpoint
admissibility (4.2), cells (4.4), departure (4.6), and the swap with its three domains (6.5).
Derived statements are never used to build these functions. The tests check them against
the definitions.

Three kinds of input are kept apart.

1. Invalid coordinates. The triple is not a coordinate triple at all: a negative radius, an
   angle outside [0, 2*pi), a value that is not a finite real number. `Point` raises
   `InvalidCoordinateError`.
2. Valid coordinates outside a domain. The triple names a location, and that location is not
   in the domain a function is defined on: an interior point passed to `radial_setpoint`, a
   site with r > 1 passed to `departure`, a centerline point passed to `swap`. Predicates
   return False. Functions defined only on a domain raise `OutOfDomainError`.
3. Boundary cases. The location is in the domain, at one of its edges: h = 0, r = 1,
   r = 1 - h. These are ordinary inputs and nothing is raised.

Python stdlib only. Use `fractions.Fraction` for r and h to keep arithmetic exact.
"""

import math
from fractions import Fraction
from numbers import Real

TWO_PI = 2 * math.pi


class InvalidCoordinateError(ValueError):
    """The values are not a coordinate triple (geometry 1.2)."""


class OutOfDomainError(ValueError):
    """Valid coordinates, outside the domain on which the function is defined."""


def _check_real(name, value):
    if isinstance(value, bool) or not isinstance(value, Real):
        raise InvalidCoordinateError("%s must be a real number, got %r" % (name, value))
    if not math.isfinite(value):
        raise InvalidCoordinateError("%s must be finite, got %r" % (name, value))


class Point(object):
    """A coordinate triple (r, theta, h) with r >= 0 and 0 <= theta < 2*pi (geometry 1.2).

    Any finite height is a valid coordinate. Whether the location belongs to the cone, is an
    exterior site or is a cell is a separate question, answered by the predicates below.
    """

    __slots__ = ("r", "theta", "h")

    def __init__(self, r, theta, h):
        _check_real("r", r)
        _check_real("theta", theta)
        _check_real("h", h)
        if r < 0:
            raise InvalidCoordinateError("r must be >= 0, got %r" % (r,))
        if not (0 <= theta < TWO_PI):
            raise InvalidCoordinateError("theta must be in [0, 2*pi), got %r" % (theta,))
        object.__setattr__(self, "r", r)
        object.__setattr__(self, "theta", theta)
        object.__setattr__(self, "h", h)

    def __setattr__(self, name, value):
        raise AttributeError("Point is immutable")

    def __eq__(self, other):
        if not isinstance(other, Point):
            return NotImplemented
        return (self.r, self.theta, self.h) == (other.r, other.theta, other.h)

    def __hash__(self):
        return hash((self.r, self.theta, self.h))

    def __repr__(self):
        return "Point(r=%r, theta=%r, h=%r)" % (self.r, self.theta, self.h)


# --- geometry 2: the canonical cone -------------------------------------------------------


def D(h):
    """Apex-depth coordinate D(h) = 1 - h (geometry 2.1)."""
    return 1 - h


def in_cone(p):
    """The canonical solid cone C: 0 <= h <= 1 and 0 <= r <= 1 - h (geometry 2.2)."""
    return 0 <= p.h <= 1 and 0 <= p.r <= 1 - p.h


def on_conical_surface(p):
    """The points of C with r = 1 - h (geometry 2.2). The apex is one of them."""
    return in_cone(p) and p.r == 1 - p.h


def on_base(p):
    """The points of C with h = 0 (geometry 2.2)."""
    return in_cone(p) and p.h == 0


def on_base_rim(p):
    """r = 1, h = 0 (geometry 2.2)."""
    return p.r == 1 and p.h == 0


def on_centerline(p):
    """r = 0, 0 <= h <= 1 (geometry 2.2)."""
    return p.r == 0 and 0 <= p.h <= 1


def is_apex(p):
    """r = 0, h = 1 (geometry 2.2)."""
    return p.r == 0 and p.h == 1


# --- geometry 3: exterior sites and interior points --------------------------------------


def is_exterior_site(p):
    """0 <= h < 1 and r >= 1 - h (geometry 3.1)."""
    return 0 <= p.h < 1 and p.r >= 1 - p.h


def is_interior(p):
    """0 <= h < 1 and 0 <= r < 1 - h (geometry 3.3)."""
    return 0 <= p.h < 1 and 0 <= p.r < 1 - p.h


def _require_exterior_site(p, what):
    if not is_exterior_site(p):
        raise OutOfDomainError("%s is defined for exterior sites only, got %r" % (what, p))


# --- geometry 4: setpoints, admissibility, cells, departure ------------------------------


def radial_setpoint(p):
    """P_r = (1 - h, theta, h) for an exterior site (geometry 4.1)."""
    _require_exterior_site(p, "radial_setpoint")
    return Point(1 - p.h, p.theta, p.h)


def vertical_setpoint(p):
    """P_v = (r, theta, 1 - r) for an exterior site (geometry 4.1).

    The result is always a coordinate triple. It is a valid setpoint only when it is a point
    of C; for r > 1 its height is negative and it is not.
    """
    _require_exterior_site(p, "vertical_setpoint")
    return Point(p.r, p.theta, 1 - p.r)


def is_valid_setpoint(q):
    """A setpoint is valid when it is a point of C (geometry 4.1)."""
    return in_cone(q)


def satisfies_two_setpoint_admissibility(p):
    """Both setpoints of an exterior site are valid (geometry 4.2)."""
    _require_exterior_site(p, "two-setpoint admissibility")
    return is_valid_setpoint(radial_setpoint(p)) and is_valid_setpoint(vertical_setpoint(p))


def is_cell(p):
    """An exterior site that satisfies two-setpoint admissibility (geometry 4.4)."""
    return is_exterior_site(p) and satisfies_two_setpoint_admissibility(p)


def departure(p):
    """d = r + h - 1 for a cell (geometry 4.6)."""
    if not is_cell(p):
        raise OutOfDomainError("departure is defined for cells only, got %r" % (p,))
    return p.r + p.h - 1


# --- geometry 6.5: the meridional swap ---------------------------------------------------


def in_E_open(p):
    """E°: 0 <= h < 1 and 1 - h < r <= 1."""
    return 0 <= p.h < 1 and 1 - p.h < p.r <= 1


def in_I_open(p):
    """I°: 0 <= h < 1 and 0 < r < 1 - h."""
    return 0 <= p.h < 1 and 0 < p.r < 1 - p.h


def in_Gamma0(p):
    """Γ₀: 0 <= h < 1 and r = 1 - h."""
    return 0 <= p.h < 1 and p.r == 1 - p.h


def swap_formula(r, h):
    """The bare formula (r, h) -> (1 - h, 1 - r), with no domain check.

    Used by the tests to show what the formula would produce outside the domains of the swap.
    """
    return (1 - h, 1 - r)


def swap(p):
    """Φ(r, theta, h) = (1 - h, theta, 1 - r) on E°, I° and Γ₀ (geometry 6.5)."""
    if not (in_E_open(p) or in_I_open(p) or in_Gamma0(p)):
        raise OutOfDomainError("swap is defined on E°, I° and Γ₀ only, got %r" % (p,))
    r2, h2 = swap_formula(p.r, p.h)
    return Point(r2, p.theta, h2)


# --- Euclidean three-space (geometry 1.3) ------------------------------------------------


def to_xyz(p):
    """The location as a point of Euclidean three-space, in floating point."""
    r, t, h = float(p.r), float(p.theta), float(p.h)
    return (r * math.cos(t), r * math.sin(t), h)


def distance(p, q):
    """Euclidean distance in the common unit (geometry 1.3), in floating point."""
    a, b = to_xyz(p), to_xyz(q)
    return math.sqrt(sum((x - y) ** 2 for x, y in zip(a, b)))


def frange(start, stop, step):
    """start, start + step, ... up to and including stop, as exact Fractions."""
    out, x = [], Fraction(start)
    stop, step = Fraction(stop), Fraction(step)
    while x <= stop:
        out.append(x)
        x += step
    return out

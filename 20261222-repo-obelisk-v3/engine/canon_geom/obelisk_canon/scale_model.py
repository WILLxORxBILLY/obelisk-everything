"""Reference definitions from canon/fields.md and canon/reference.md, for the tests here.

Only definitions are implemented: the shared boundary Γ (fields 2.1), the pair (a, b)
(fields 3.1) with its inverse (fields 3.2), the scale coordinate s (reference 3.4) and the
contraction T_c (reference 3.5). Derived statements are checked in the tests, not used here.

The three kinds of input of canon_model.py are kept apart in the same way.

1. Invalid. A contraction factor outside 0 < c <= 1, or a value that is not a finite real
   number: `InvalidParameterError`. Invalid coordinates still raise
   `canon_model.InvalidCoordinateError`.
2. Valid, outside a domain. The pair of a location that is not a cell; an (a, b) outside
   0 <= b <= a < 1; s at a height outside 0 <= h < 1: `canon_model.OutOfDomainError`.
3. Boundary cases. c = 1, a = b, b = 0, a = 0, h = 0. Ordinary inputs.

Python stdlib only.
"""

import math
from numbers import Real

from . import canon_model as cm
from .canon_model import OutOfDomainError, Point


class InvalidParameterError(ValueError):
    """A parameter is not in the range its definition allows."""


def check_factor(c):
    """A contraction factor: a finite real number with 0 < c <= 1 (reference 3.5)."""
    if isinstance(c, bool) or not isinstance(c, Real) or not math.isfinite(c):
        raise InvalidParameterError("c must be a finite real number, got %r" % (c,))
    if not (0 < c <= 1):
        raise InvalidParameterError("c must satisfy 0 < c <= 1, got %r" % (c,))
    return c


# --- fields 2.1 ----------------------------------------------------------------------------


def in_Gamma(p):
    """Γ: r = 1 - h with 0 <= h <= 1. The conical surface with the apex point (fields 2.1)."""
    return p.r == 1 - p.h and 0 <= p.h <= 1


# --- fields 3.1, 3.2 -----------------------------------------------------------------------


def pair(p):
    """(a, b) = (h, 1 - r) for a cell (fields 3.1). Defined for cells only."""
    if not cm.is_cell(p):
        raise OutOfDomainError("the pair (a, b) is defined for cells only, got %r" % (p,))
    return (p.h, 1 - p.r)


def in_pair_range(a, b):
    """0 <= b <= a < 1 (fields 3.2)."""
    return 0 <= b <= a < 1


def from_pair(a, b, theta):
    """The inverse of the pairing: (r, theta, h) = (1 - b, theta, a) (fields 3.2)."""
    if not in_pair_range(a, b):
        raise OutOfDomainError("(a, b) must satisfy 0 <= b <= a < 1, got (%r, %r)" % (a, b))
    return Point(1 - b, theta, a)


# --- reference 3.4, 3.5 --------------------------------------------------------------------


def s(h):
    """Scale coordinate s(h) = -log(1 - h) for 0 <= h < 1 (reference 3.4). Floating point."""
    if not (0 <= h < 1):
        raise OutOfDomainError("s is defined for 0 <= h < 1, got %r" % (h,))
    return -math.log(1 - h)


def contract(c, p):
    """T_c(r, theta, h) = (c*r, theta, 1 - c*(1 - h)) for 0 < c <= 1 (reference 3.5)."""
    check_factor(c)
    return Point(c * p.r, p.theta, 1 - c * (1 - p.h))

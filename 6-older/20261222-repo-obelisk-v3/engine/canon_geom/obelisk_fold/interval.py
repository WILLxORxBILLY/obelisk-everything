"""Finite, exact candidate above Obelisk's canonical boundary-height pairing.

Two modes are deliberately separate:
* encode_cut: one bit of TOTAL state entropy for a fixed public threshold;
* masked_encode: one logical bit plus n-1 independent mask bits, if supplied.

No cryptographic randomness is generated here. Callers supply all masks.
"""

from dataclasses import dataclass
from fractions import Fraction
from numbers import Rational

from obelisk_canon.canon_model import Point, is_cell, is_interior


def _bit(value):
    if type(value) is not int or value not in (0, 1):
        raise ValueError("a bit must be the integer 0 or 1")
    return value


def _height(value):
    if isinstance(value, bool) or not isinstance(value, Rational):
        raise ValueError("use an integer or Fraction for an exact height")
    value = Fraction(value)
    if not 0 <= value < 1:
        raise ValueError("boundary heights must satisfy 0 <= h < 1")
    return value


def xor(values):
    """XOR with the empty interval's identity value 0."""
    result = 0
    for value in values:
        result ^= _bit(value)
    return result


@dataclass(frozen=True)
class BoundaryInterval:
    low: Fraction
    high: Fraction
    theta: float = 0.0

    def __post_init__(self):
        object.__setattr__(self, "low", _height(self.low))
        object.__setattr__(self, "high", _height(self.high))
        if self.low > self.high:
            raise ValueError("interval endpoints must be ordered")
        # The canonical constructor validates the angular coordinate.
        self.cell()

    def cell(self):
        return Point(1 - self.low, self.theta, self.high)

    def split(self, height):
        height = _height(height)
        if not self.low < height < self.high:
            raise ValueError("split height must be strictly inside the interval")
        return (
            BoundaryInterval(self.low, height, self.theta),
            BoundaryInterval(height, self.high, self.theta),
        )

    def join(self, upper):
        if self.theta != upper.theta or self.high != upper.low:
            raise ValueError("join requires adjacent intervals at the same angle")
        return BoundaryInterval(self.low, upper.high, self.theta)

    def coefficient(self, threshold):
        threshold = _height(threshold)
        return int(self.low < threshold <= self.high)

    def expression(self, bit, threshold):
        return _bit(bit) * self.coefficient(threshold)

    def contract(self, factor):
        if isinstance(factor, bool) or not isinstance(factor, Rational):
            raise ValueError("use an exact rational contraction factor")
        factor = Fraction(factor)
        if not 0 < factor <= 1:
            raise ValueError("contraction requires 0 < factor <= 1")
        return BoundaryInterval(
            1 - factor * (1 - self.low),
            1 - factor * (1 - self.high),
            self.theta,
        )


def field_at(point, bit, threshold):
    """Candidate symmetric expression on the canonical swap's domains.

    Symmetry of these values is an added model assumption, not a field law
    deduced from the geometry. Excludes the centerline and apex.
    """
    if point.r <= 0 or not (is_cell(point) or is_interior(point)):
        raise ValueError("point must belong to the off-axis interior or cell domain")
    a, b = point.h, 1 - point.r
    interval = BoundaryInterval(min(a, b), max(a, b), point.theta)
    return interval.expression(bit, threshold)


def _partition(vertices):
    vertices = tuple(_height(v) for v in vertices)
    if len(vertices) < 2 or any(a >= b for a, b in zip(vertices, vertices[1:])):
        raise ValueError("a partition needs at least two strictly increasing heights")
    return vertices


def encode_cut(bit, vertices, threshold):
    """Encode on consecutive cells; require that the root interval crosses the cut."""
    bit = _bit(bit)
    vertices = _partition(vertices)
    threshold = _height(threshold)
    if not vertices[0] < threshold <= vertices[-1]:
        raise ValueError("the root interval must cross the threshold")
    return tuple(
        BoundaryInterval(a, b).expression(bit, threshold)
        for a, b in zip(vertices, vertices[1:])
    )


def refine_cut(interval, value, split_height, threshold):
    """Refine using only the parent value and fixed public geometry/template.

    No access to the original logical bit and no new randomness is needed.
    An interval not crossing the cut must carry zero in the strict code.
    """
    value = _bit(value)
    if value and not interval.coefficient(threshold):
        raise ValueError("an inactive interval must have value zero")
    children = interval.split(split_height)
    return tuple((child, value * child.coefficient(threshold)) for child in children)


def decode_cut(shares, vertices, threshold):
    """Decode and reject off-code states; this is consistency checking, not authentication."""
    shares = tuple(_bit(value) for value in shares)
    coefficient = encode_cut(1, vertices, threshold)
    if len(shares) != len(coefficient):
        raise ValueError("share count must match the partition")
    bit = xor(shares)
    if shares != tuple(bit * c for c in coefficient):
        raise ValueError("shares are outside the fixed-cut code")
    return bit


def coarse_grain(shares, block_sizes):
    """Merge consecutive blocks by XOR. Sizes are public protocol metadata."""
    shares = tuple(_bit(value) for value in shares)
    sizes = tuple(block_sizes)
    if not sizes or any(type(size) is not int or size <= 0 for size in sizes):
        raise ValueError("block sizes must be positive integers")
    if sum(sizes) != len(shares):
        raise ValueError("block sizes must cover every share exactly once")
    result = []
    start = 0
    for size in sizes:
        result.append(xor(shares[start:start + size]))
        start += size
    return tuple(result)


def masked_encode(bit, masks):
    """Endpoint potentials (0, *masks, bit) induce adjacent XOR shares.

    For independent fair masks, this is uniform on the parity-bit fiber.
    n shares require n-1 mask bits; it does NOT have one bit of total entropy.
    """
    vertices = (0,) + tuple(_bit(mask) for mask in masks) + (_bit(bit),)
    return tuple(a ^ b for a, b in zip(vertices, vertices[1:]))


def gauge_flip(shares, interior_vertex):
    """Flip an internal potential: toggle its two incident shares."""
    result = list(_bit(value) for value in shares)
    if type(interior_vertex) is not int or not 1 <= interior_vertex < len(result):
        raise ValueError("internal vertex must lie strictly between the endpoints")
    result[interior_vertex - 1] ^= 1
    result[interior_vertex] ^= 1
    return tuple(result)


def split_share(bit, mask):
    """Randomized refinement when mask is a supplied independent fair bit."""
    bit, mask = _bit(bit), _bit(mask)
    return mask, mask ^ bit

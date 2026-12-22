"""Exact Kelvin identity and rational cone-angle control."""

from fractions import Fraction as F

from math import isqrt, prod

PAD_HALF_SIDE = F(1, 1024)

P, Q = F(3, 8), F(1, 2)

STEP = PAD_HALF_SIDE / 2

HALF_ANGLE_TANGENT = PAD_HALF_SIDE / 2

COSINE = (1 - HALF_ANGLE_TANGENT**2) / (1 + HALF_ANGLE_TANGENT**2)

SINE = 2 * HALF_ANGLE_TANGENT / (1 + HALF_ANGLE_TANGENT**2)

DEPTHS = (P - STEP, P, P + STEP)

def cone_point(depth, cosine=F(1), sine=F(0)):
    return depth * cosine, depth * sine, depth

def stations(depths=DEPTHS):
    return tuple(cone_point(depth) for depth in depths) + (
        cone_point(Q, COSINE, SINE), cone_point(Q, COSINE, -SINE)
    )

def squared_distance(left, right):
    return sum((a - b)**2 for a, b in zip(left, right))

def image_response_squared(receiver, source, center, radius):
    """Evaluate (4*pi*H)^2 directly from the Kelvin image and its strength."""
    source_distance_squared = squared_distance(source, center)
    if min(source_distance_squared, squared_distance(receiver, center)) <= radius**2:
        raise ValueError("Source and receiver must be outside the grounded sphere")
    image = tuple(z + radius**2 * (y - z) / source_distance_squared
                  for y, z in zip(source, center))
    strength_squared = radius**2 / source_distance_squared
    return strength_squared / squared_distance(receiver, image)

def exact_square_root(value):
    numerator, denominator = isqrt(value.numerator), isqrt(value.denominator)
    if numerator**2 != value.numerator or denominator**2 != value.denominator:
        raise ValueError("Expected a rational square")
    return F(numerator, denominator)

def sqrt_bounds(number):
    scale = 10**24
    lower = isqrt(number.numerator * scale**2 // number.denominator)
    return F(lower, scale), F(lower + 1, scale)

def transverse_chord_squared(depth, offset, k_squared=F(2)):
    """Keep slant sqrt(2)*depth fixed and vary k=1/sin(half-angle)."""
    tangent_lo, tangent_hi = sqrt_bounds(offset**2 / (2 * depth**2))
    root_lo, root_hi = sqrt_bounds(k_squared)
    # atan and sin are increasing throughout these positive subpad angles.
    assert 0 < tangent_lo < tangent_hi < F(1, 100)
    angle_lo = root_lo * (tangent_lo - tangent_lo**3 / 3)
    angle_hi = root_hi * (tangent_hi - tangent_hi**3 / 3 + tangent_hi**5 / 5)
    assert angle_hi < F(1, 10)
    sin_lo = angle_lo - angle_lo**3 / 6
    sin_hi = angle_hi - angle_hi**3 / 6 + angle_hi**5 / 120
    factor = 4 * (2 * depth**2 + offset**2) / k_squared
    return factor * sin_lo**2, factor * sin_hi**2

def check_chord_identity():
    """Use the Kelvin image directly, allowing a different radius, center and gain."""
    points = stations((P - STEP, P + STEP, Q))
    for center, radius, gain in (((F(1, 8), F(-1, 16), F(1, 2)), F(1, 16), F(3, 7)),
                                 ((Q, F(0), P), F(1, 64), F(7, 3))):
        self_reads = [1 / (gain * exact_square_root(image_response_squared(x, x, center, radius)))
                      for x in points]
        for i, x in enumerate(points):
            for j, y in enumerate(points):
                cross_squared = 1 / (gain**2 * image_response_squared(x, y, center, radius))
                assert cross_squared - self_reads[i] * self_reads[j] == squared_distance(x, y) / gain**2

    low_pad = transverse_chord_squared(P, STEP)
    high_pad = transverse_chord_squared(Q, STEP)
    gap_lo, gap_hi = high_pad[0] - low_pad[1], high_pad[1] - low_pad[0]
    assert F("1.178e-13") < gap_lo < gap_hi < F("1.180e-13")
    assert F("1.235e-7") < gap_lo / low_pad[1] < gap_hi / low_pad[0] < F("1.238e-7")
    print(f"Squared-chord difference, gain 1: [{float(gap_lo):.11g}, {float(gap_hi):.11g}]")
    ratio_hi = F(1)
    for k_squared in (F(4, 3), F(2), F(4)):  # Half-angles 60, 45, 30 degrees.
        near = transverse_chord_squared(P, STEP, k_squared)
        far = transverse_chord_squared(Q, STEP, k_squared)
        assert ratio_hi < far[0] / near[1]
        ratio_hi = far[1] / near[0]

if __name__ == "__main__":
    check_chord_identity()

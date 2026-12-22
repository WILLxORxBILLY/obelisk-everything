"""One calibrated pair of sub-pad reads on three published two-mode fixtures."""
from fractions import Fraction as F
from math import atan2, hypot, isclose, sqrt

HALF = F(1, 2**20)
OFFSET = F(1, 2**11)
CONE_WIDTH = F(1, 512)
CONE_ANGULAR = F(1, 16)
FLAT_ANGULAR = (F(2762, 10**6), F(2763, 10**6))


def flat_ratio(ell):
    # The tangential-coordinate factor averages identically on both masks.
    # Central average of |v| is h/2. All rim v are positive, averaging to b.
    return (ell - OFFSET) / (ell - HALF/2)


def cone_lower(vmax):
    # Radius R0=sqrt(2)/2. For |l|<=h, R0+l>1/2.
    # |x| <= R0 |v|/(R0+l) < 2|v|.
    # |s-q| <= |l| + 2*v² by rationalizing the difference of radii.
    return (1-(HALF + 2*vmax**2)/CONE_WIDTH) * (1-2*vmax/CONE_ANGULAR)


def sample(cone, center, width, ell, count):
    h = float(HALF)
    radius = sqrt(0.5)
    samples = [h*((2*i+1)/count-1) for i in range(count)]
    total = 0.
    for l in samples:
        for dv in samples:
            v = center+dv
            if cone:
                s = hypot(radius+l, v)/sqrt(2)
                x = radius*atan2(v, radius+l)
            else:
                s, x = 0.5+l/sqrt(2), v
            total += max(0., 1-abs(s-0.5)/width)*max(0., 1-abs(x)/ell)
    return total/count**2


def main():
    assert OFFSET + HALF < F(1, 1024)
    low, high = FLAT_ANGULAR
    # Original flat ell=sqrt(3/E); enclose the whole earlier energy certificate.
    assert low**2 < F(3, 393201) < F(3, 393199) < high**2
    # The stronger fixture provides the following independent energy enclosure.
    assert low**2 < 3/F('393189.797') < 3/F('393157.737') < high**2
    # Assert positivity of the individual tent lower bounds before multiplying.
    v = OFFSET + HALF
    assert HALF+2*v*v < CONE_WIDTH and 2*v < CONE_ANGULAR
    cone_bounds = cone_lower(v), 1/cone_lower(HALF)
    flat_bounds = flat_ratio(low), flat_ratio(high)
    assert cone_bounds[0] > F(98,100) and flat_bounds[1] < F(85,100)
    print('Cone ratio bounds', *(float(x) for x in cone_bounds))
    print('Flat ratio bounds', *(float(x) for x in flat_bounds))
    for cone, width, ell in ((True, float(CONE_WIDTH), float(CONE_ANGULAR)),
                             (False, .04234, sqrt(3/393200)),
                             (False, .042, sqrt(3/393170))):
        values = [sample(cone, float(OFFSET), width, ell, n)/sample(cone, 0., width, ell, n)
                  for n in (32, 64)]
        lower, upper = cone_bounds if cone else flat_bounds
        assert all(float(lower) <= value <= float(upper) for value in values)
        assert isclose(*values, abs_tol=1e-7, rel_tol=0.)
        if not cone:
            assert isclose(values[-1], float(flat_ratio(ell)), abs_tol=1e-10)
        print('Midpoint integration, 32/64 per side:', *values)


if __name__ == '__main__':
    main()

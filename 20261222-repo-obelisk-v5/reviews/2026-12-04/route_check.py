"""Exact disk/centroid, reflection and four-corner comparisons on a rational grid."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import isclose, log


def main():
    depths = [F(i, 16) for i in range(1, 17)]
    cells = list(combinations_with_replacement(depths, 2))
    for x, y in cells:
        d = y-x
        area = d**2 / 2
        outside = 2 * area * (2*y+x) / 3
        inside = 2 * area * (y+2*x) / 3
        # Disk integrals divided by π; centroid formulas above use triangle area.
        primitive = (y**3-x**3) / 3
        assert outside == y*y*d - primitive
        assert inside == primitive - x*x*d
        assert outside-inside == d**3 / 3
        midpoint = (x+y)/2
        hit_squared = (midpoint-x)**2 + (y-midpoint)**2
        for z in depths:
            assert (z-x)**2 + (y-z)**2 == hit_squared + 2*(z-midpoint)**2
        assert 4*hit_squared == 2*d*d
    rectangles = 0
    for a,b in combinations(depths, 2):
        for c,d in combinations(depths, 2):
            if b > c:
                continue
            rectangles += 1
            aligned = ((c-a)**3+(d-b)**3)/2
            crossed = ((d-a)**3+(c-b)**3)/2
            assert (crossed-aligned)/3 == (b-a)*(d-c)*(c+d-a-b)/2 > 0
            assert (d-a)+(c-b) == (c-a)+(d-b)
            assert (d/a)*(c/b) == (c/a)*(d/b)
    # Midpoint quadrature in u=x/y; integrate the missing apex tail analytically.
    from math import fsum
    count = 2048
    def integral(lower, upper):
        step = (upper-lower)/count
        return step * fsum(-log(lower+(i+0.5)*step) for i in range(count))
    lower = 2.**-16
    approx = fsum(integral(2.**-k,2.**(1-k)) for k in range(1,17))
    assert isclose(approx+lower*(1-log(lower)), 1, abs_tol=1e-8, rel_tol=0)
    print(f"{len(cells)} cells and {rectangles} ordered rectangles passed")
    print(f"Log-ratio integral with analytic lower tail: {approx+lower*(1-log(lower)):.12f}")


if __name__ == "__main__":
    main()

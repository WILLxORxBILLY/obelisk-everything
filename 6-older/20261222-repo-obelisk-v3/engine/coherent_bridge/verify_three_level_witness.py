"""Exact witness certificate for levels {-h, 0, h}, 0 <= h <= sqrt(2).

Run with .venv/bin/python engine/coherent_bridge/verify_three_level_witness.py.
Requires python-flint. The six parameter regions cover all complex orthonormal pairs.
On each region a positive multiplier gives a polynomial with nonnegative coefficients.
"""

from collections import Counter, defaultdict
from itertools import product as cartesian_product

from flint import fmpz_mpoly_ctx


RING = fmpz_mpoly_ctx.get(("k", "b", "p", "q"))
FULL = fmpz_mpoly_ctx.get(("k", "b", "p", "q", "t", "left", "middle", "right"))
K, B, P, Q, T, LEFT, MIDDLE, RIGHT = FULL.gens()
ZERO = 0 * K
ONE = ZERO + 1
H2 = T * (1 + T)


# Pairs represent x + i h y over the integer polynomial ring, h^2 = t(1+t).
def add(left, right):
    return left[0] + right[0], left[1] + right[1]


def scale(factor, value):
    return factor * value[0], factor * value[1]


def conjugate(value):
    return value[0], -value[1]


def product(left, right):
    a, b = left
    c, d = right
    return a*c - H2*b*d, a*d + b*c


def dot(row, column):
    value = ZERO, ZERO
    for a, b in zip(row, column):
        value = add(value, product(a, b))
    return value


def witness_polynomial():
    # In a level basis aligned with v, its three unnormalized amplitudes are
    # (1,b,k). The part of u along these axes is first + (p+i h q) second.
    v = [ONE, B, K, ZERO, ZERO, ZERO]
    first = [K, ZERO, -ONE]
    second = [-B, 1 + K*K, -B*K]
    u = [add((x, ZERO), scale(y, (P, Q))) for x, y in zip(first, second)]

    # At each level one further axis holds the entire perpendicular part
    # of u. Its squared amplitude enters as a weight in inner products.
    u += [(ONE, ZERO)] * 3
    weights = [ONE, ONE, ONE, LEFT, MIDDLE, RIGHT]
    nv = sum(x*x for x in v)
    nu = dot(u, [scale(weight, conjugate(x)) for weight, x in zip(weights, u)])[0]

    d, r = 1 + T, 1 + 2*T
    denominator = r*r*(1 + H2)
    matrix = []
    for i in range(6):
        row = []
        for j in range(6):
            entry = add(scale(nv, product(u[i], conjugate(u[j]))),
                        (-nu*v[i]*v[j], ZERO))
            gap = i % 3 - j % 3
            factor = denominator // (1 + H2*gap*gap)
            row.append(scale(weights[j], product(entry, (factor, -gap*factor))))
        matrix.append(row)

    # M = denominator nu nv X, w = denominator diag(c) v.
    # At -h the unscaled overlap is (d + 2 h^2 + i h r)/r^2.
    left_overlap = scale(1 + H2, (d + 2*H2, r))
    w = [left_overlap, (r*r*d*B, ZERO), scale(K, conjugate(left_overlap))]
    w += [(ZERO, ZERO)] * 3
    y = [dot(row, w) for row in matrix]
    shift = (denominator // r)*nu*nv
    shifted = [add(dot(row, y), scale(shift, yi)) for row, yi in zip(matrix, y)]
    real, imag = dot([scale(weight, conjugate(yi)) for yi, weight in zip(y, weights)],
                     shifted)
    assert not imag
    return -real


def reverse_axis(poly, axis):
    """Return x^degree poly(...,1/x,...)."""
    degree = poly.degrees()[axis]
    terms = {}
    for powers, coefficient in poly.terms():
        indices = list(powers)
        indices[axis] = degree - indices[axis]
        terms[tuple(indices)] = coefficient
    return poly.context().from_dict(terms)


def translate_one(poly, axis):
    variables = list(poly.context().gens())
    variables[axis] += 1
    return poly.compose(*variables)


def unit_interval(poly, axis):
    """Substitute x = 1/(1+t) and clear its positive denominator."""
    return translate_one(reverse_axis(poly, axis), axis)


def certify(poly):
    """Multiply by a positive polynomial until all coefficients are nonnegative."""
    counts = []
    for step in range(3):
        # Asking for all exponent tuples is expensive on the last product.
        # A coefficient-only scan suffices on every successful leaf.
        if min(poly.coeffs()) >= 0:
            return counts + [0]
        negatives = {powers: -value for powers, value in poly.terms() if value < 0}
        counts.append(len(negatives))
        if step < 2:
            # With H = A-B, where A,B have nonnegative coefficients and
            # disjoint supports, the multiplier is A+B. It is positive on
            # the open orthant. Boundary points follow by continuity.
            poly *= poly + 2*RING.from_dict(negatives)

    # Only three negative coefficients survive on the last region.
    # For the next product A^2-B^2, check exactly the support of B^2.
    assert len(negatives) == 3
    for powers, needed in (RING.from_dict(negatives)**2).terms():
        for delta in cartesian_product(range(-3, 4), repeat=4):
            left = tuple(int(power)//2 + shift for power, shift in zip(powers, delta))
            right = tuple(int(power) - i for power, i in zip(powers, left))
            if min(left + right) < 0:
                continue
            a, b = poly[left], poly[right]
            if a > 0 and b > 0 and a*b >= needed:
                break
        else:
            raise ArithmeticError(f"Uncertified coefficient at {powers}")
    return counts + [0]


def main():
    # t = (sqrt(1+4h^2)-1)/2 lies in [0,1]. Substitute t=1/(1+s).
    # Prove coefficientwise positivity in s and the three residual masses.
    expanded = unit_interval(witness_polynomial(), 4)
    groups = defaultdict(dict)
    for powers, value in expanded.terms():
        groups[powers[4:]][powers[:4]] = value

    k, b, p, q = RING.gens()
    counts = Counter()
    for terms in groups.values():
        form = RING.from_dict(terms)
        form //= form.content()
        for sign in (-1, 1):
            # The fresh variables on the right are nonnegative. These charts
            # split q at zero and b/4, the slope of a quadratic zero at h^2=2.
            for mass, phase in [(b, -q), (b + 4*q, q), (4*b, b + q)]:
                chart = unit_interval(form.compose(k, mass, sign*p, phase), 0)
                counts[len(certify(chart)) - 1] += 1
    print(f"Certified {len(groups)} coefficient polynomials on six charts each.")
    print(f"Charts by number of positive multipliers: {dict(sorted(counts.items()))}")


if __name__ == "__main__":
    main()

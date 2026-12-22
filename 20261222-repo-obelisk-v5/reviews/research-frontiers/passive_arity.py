"""Exact certificates for passive and weak-mask five-endpoint examples."""
from fractions import Fraction as Q
from itertools import combinations

N = 5
SUPPORTS = tuple(combinations(range(N), 2))


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def multiply(matrix, vector):
    return tuple(dot(row, vector) for row in matrix)


def make_write(i, j, weights):
    return tuple(weights[0] if k == i else weights[1] if k == j else Q(0)
                 for k in range(N))


def shares(vector):
    return [value / sum(vector) for value in vector if value]


def check_supports(matrix, writes):
    minimum = Q(1)
    for support, x in zip(SUPPORTS, writes):
        y = multiply(matrix, x)
        assert {i for i, value in enumerate(x) if value} == set(support)
        assert {i for i, value in enumerate(y) if value} == set(range(N)) - set(support)
        assert min(x) == min(y) == 0
        minimum = min(minimum, *shares(x), *shares(y))
    return minimum


def passive(s):
    pattern = (-s, Q(1), s, s, s * s)
    matrix = tuple(tuple(pattern[(j - i) % N] for j in range(N)) for i in range(N))
    weights = {1: (Q(1), s), N - 1: (s, Q(1))}
    writes = tuple(make_write(i, j, weights.get(j - i, (Q(1), Q(1))))
                   for i, j in SUPPORTS)
    return matrix, writes


def gram(matrix):
    columns = tuple(zip(*matrix))
    return tuple(tuple(dot(x, y) for y in columns) for x in columns)


def positive_definite(matrix):
    # Successive exact Schur complements test positive definiteness.
    while matrix:
        pivot = matrix[0][0]
        if pivot <= 0:
            return False
        matrix = tuple(
            tuple(matrix[i][j] - matrix[i][0] * matrix[0][j] / pivot
                  for j in range(1, len(matrix)))
            for i in range(1, len(matrix))
        )
    return True


def shifted(matrix, diagonal, sign):
    return tuple(tuple(sign * (value - (diagonal if i == j else 0))
                       for j, value in enumerate(row))
                 for i, row in enumerate(matrix))


def check_passive(a):
    s = 2 * a / (1 - 2 * a)
    matrix, writes = passive(s)
    minimum = check_supports(matrix, writes)
    assert minimum == Q(25, 1202) > a
    eta = 3 * s + s * s
    assert eta < 1
    square = gram(matrix)
    # Exact rational outer and inner bounds for extreme eigenvalues.
    assert positive_definite(shifted(square, Q("0.941"), 1))
    assert not positive_definite(shifted(square, Q("0.942"), 1))
    assert not positive_definite(shifted(square, Q("1.088"), -1))
    assert positive_definite(shifted(square, Q("1.089"), -1))
    assert Q("1.036")**4 < Q("1.088") / Q("0.942")
    assert Q("1.089") / Q("0.941") < Q("1.038")**4
    print(f"Passive minimum active share {minimum}; balanced cap in (1.036, 1.038).")


def weak(s):
    pattern = (-s, Q(1), s, s * s)
    matrix = ((Q(-1), s, s, s, s),) + tuple(
        (Q(1),) + tuple(pattern[(j - i) % 4] for j in range(1, N))
        for i in range(1, N)
    )
    weights = {1: (Q(1), s), 3: (s, Q(1))}
    writes = tuple(make_write(i, j, (s, Q(1)) if i == 0 else
                              weights.get(j - i, (Q(1), Q(1))))
                   for i, j in SUPPORTS)
    return matrix, writes


def check_weak(a):
    s = 2 * a
    contrast = Q(1, 10000)
    matrix, writes = weak(s)
    minimum = check_supports(matrix, writes)
    assert minimum == Q(13, 363) > a

    def mask(x):
        return ((1 - contrast) * x[0], *x[1:])

    def stretch(x):
        # A rational stretch of six on the uniform axis at this example.
        return tuple(value + sum(x) for value in x)

    pair_receiver = tuple(zip(*(stretch(column) for column in zip(*matrix))))
    square = gram(pair_receiver)
    assert positive_definite(shifted(square, Q(1, 9), 1))
    assert positive_definite(shifted(square, Q(100), -1))

    angle_cap = Q("0.0000031")
    sine_floor = angle_cap - angle_cap**3 / 6
    for x in writes:
        z = multiply(matrix, mask(x))
        competing = mask(multiply(matrix, x))
        assert min(sum(z), sum(competing)) >= 1
        difference = tuple(b - a for a, b in zip(z, competing))
        assert dot(difference, difference) <= 5 * (contrast * s)**2
        p, q = stretch(z), stretch(competing)
        cross = dot(p, q)
        product = dot(p, p) * dot(q, q)
        assert cross > 0 and product - cross**2 < product * sine_floor**2
    print(f"Weak mask minimum active share {minimum}; all angles below 3.1 microradians.")


if __name__ == "__main__":
    check_passive(Q(1, 50))
    check_weak(Q(1, 50))

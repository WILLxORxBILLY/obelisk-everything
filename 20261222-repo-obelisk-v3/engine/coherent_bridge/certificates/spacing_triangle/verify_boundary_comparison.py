"""An exact failure of maximization on the collision boundary for fixed ports."""
from math import prod
from flint import fmpq, fmpq_mpoly_ctx


ctx = fmpq_mpoly_ctx.get(("x",))
x, = ctx.gens()
one = 1 + 0 * x


def multiply(z, w):
    return z[0] * w[0] - 2 * z[1] * w[1], z[0] * w[1] + z[1] * w[0]


def conjugate(z):
    return z[0], -z[1]


def times(z, scale):
    return z[0] * scale, z[1] * scale


def sum_pairs(values):
    return tuple(map(sum, zip(*values)))


def inner(z, w):
    return sum_pairs(multiply(conjugate(i), j) for i, j in zip(z, w))


def evaluate(levels, base):
    # Physical levels are sqrt(2) * levels/base. Both entries in a complex
    # pair are rational polynomials, with the second multiplied by i*sqrt(2).
    denominators = [[base**2 + 2 * (s - t)**2 for t in levels] for s in levels]
    common = prod((denominators[i][j] for i in range(4) for j in range(i)), start=one)
    kernel = [[times((base, t - s), base * (common / denominators[i][j]))
               for j, t in enumerate(levels)] for i, s in enumerate(levels)]
    u = [(-2, -1), (2, 1), (0, 1), (0, -1)]
    assert inner(u, u) == (16, 0) and sum_pairs(u) == (0, 0)
    source = [[sum_pairs((multiply(p, conjugate(q)), (-4, 0))) for q in u] for p in u]
    matrix = [[multiply(kernel[i][j], source[i][j]) for j in range(4)] for i in range(4)]
    w = [sum_pairs((multiply((2, 1), row[0]), multiply((2, -1), row[-1])))
         for row in kernel]

    def apply(vector):
        return [sum_pairs(multiply(m, v) for m, v in zip(row, vector)) for row in matrix]

    z = apply(w)
    cube, square = inner(z, apply(z)), inner(z, z)
    assert cube[1] == square[1] == 0
    numerator = 3 * cube[0] + 16 * common * square[0]
    denominator = 3 * 16**3 * 64 * common**5
    return numerator, denominator, inner(w, w)[0], 64 * common**2


def verify():
    interior = [-one, -one / 5, one / 4, one]
    num, den, weight, norm = evaluate(interior, one)
    assert num / den == fmpq(-1116857820553791367, 23573146703228863488)
    assert weight / norm == fmpq(106453, 187986)
    assert (20 * num + den).to_dict()[(0,)] > 0
    base = 1 + x
    movable = x - 1
    boundaries = ((-base, -base, movable, base), (-base, movable, movable, base),
                  (-base, movable, base, base))
    for levels in boundaries:
        num, den, _, _ = evaluate(levels, base)
        certificate = -(20 * num + den)
        assert certificate.total_degree() == 60
        assert len(certificate.coeffs()) == 61 and min(certificate.coeffs()) > 0
    print("Every collision face has F < -1/20. The specified interior pair has -1/20 < F < 0.")


if __name__ == "__main__":
    verify()

"""Checks for geometric-dynamics-investigation.md §13; stdlib only.

Exact rational counterexamples supplement the analytic arguments. Numerical
samples are not proofs of the general channel-domain criterion.
"""

from fractions import Fraction as F
from math import cos, sin, sqrt


def add(a, b):
    return [[x + y for x, y in zip(ar, br)] for ar, br in zip(a, b)]


def scale(c, a):
    return [[c * x for x in row] for row in a]


def mul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(len(b)))
             for j in range(len(b[0]))] for i in range(len(a))]


def dagger(a):
    return [[a[j][i].conjugate() for j in range(len(a))]
            for i in range(len(a[0]))]


def trace(a):
    return sum(a[i][i] for i in range(len(a)))


def kron(a, b):
    return [[x * y for x in ar for y in br] for ar in a for br in b]


def outer(v):
    return [[x * y.conjugate() for y in v] for x in v]


def close(a, b, tol=1e-11):
    assert abs(a - b) <= tol, (a, b)


def matrix_close(a, b):
    assert (len(a), len(a[0])) == (len(b), len(b[0]))
    for ar, br in zip(a, b):
        for x, y in zip(ar, br):
            close(x, y)


I = [[1, 0], [0, 1]]
X = [[0, 1], [1, 0]]
Y = [[0, -1j], [1j, 0]]
Z = [[1, 0], [0, -1]]
P0 = [[1, 0], [0, 0]]
P1 = [[0, 0], [0, 1]]
PAULIS = (X, Y, Z)


def state(r, depth, theta):
    assert 0 < depth <= r <= 1
    transverse = sqrt(max(0, r * r - depth * depth))
    offdiag = transverse * complex(cos(theta), -sin(theta)) / 2
    return [[(1 + depth) / 2, offdiag],
            [offdiag.conjugate(), (1 - depth) / 2]]


def bloch(a):
    return tuple(trace(mul(a, p)).real for p in PAULIS)


def unitary(u, a):
    return mul(mul(u, a), dagger(u))


def channel(ks, a):
    result = [[0 for _ in a] for _ in a]
    for k in ks:
        result = add(result, unitary(k, a))
    return result


def kraus_complete(ks):
    total = [[0, 0], [0, 0]]
    for k in ks:
        total = add(total, mul(dagger(k), k))
    matrix_close(total, I)


def marginal(a, keep):
    assert keep in (0, 1)
    if keep == 0:
        return [[sum(a[2 * i + k][2 * j + k] for k in range(2))
                 for j in range(2)] for i in range(2)]
    return [[sum(a[2 * k + i][2 * k + j] for k in range(2))
             for j in range(2)] for i in range(2)]


def partial_transpose_b(a):
    return [[a[2 * i + ell][2 * k + j]
             for k in range(2) for ell in range(2)]
            for i in range(2) for j in range(2)]


def choi(action):
    result = [[0] * 4 for _ in range(4)]
    for i in range(2):
        for j in range(2):
            e = [[0, 0], [0, 0]]
            e[i][j] = 1
            result = add(result, kron(e, action(e)))
    return result


def observables_and_operations():
    count = 0
    matrix_close(add(mul(X, Y), scale(-1, mul(Y, X))), scale(2j, Z))
    for r, depth in ((.2, .1), (.7, .3), (1., .6), (.4, .4), (1., 1.)):
        for theta in (0., .7, 2.4):
            a = state(r, depth, theta)
            rx, ry, rz = bloch(a)
            close(rx * rx + ry * ry + rz * rz, r * r)
            close(rz, depth)
            reconstructed = scale(.5, I)
            for coord, p in zip((rx, ry, rz), PAULIS):
                reconstructed = add(reconstructed, scale(coord / 2, p))
            matrix_close(a, reconstructed)
            for n in ((1, 0, 0), (0, 1, 0), (0, 0, 1), (.6, 0, .8)):
                effect = scale(.5, I)
                for coord, p in zip(n, PAULIS):
                    effect = add(effect, scale(coord / 2, p))
                prob = trace(mul(a, effect)).real
                close(prob, (1 + sum(x * y for x, y in zip(n, (rx, ry, rz)))) / 2)
                assert -1e-12 <= prob <= 1 + 1e-12
            radial = state(depth, depth, theta)
            vertical = state(r, r, theta)
            matrix_close(radial, channel((P0, P1), a))
            matrix_close(radial, scale(.5, add(a, unitary(Z, a))))
            close(trace(mul(vertical, vertical)), trace(mul(a, a)))
            close(4 * abs(a[0][1]) ** 2, (r - depth) * (r + depth))
            for alpha in (.3, 2.):
                u = [[complex(cos(alpha / 2), -sin(alpha / 2)), 0],
                     [0, complex(cos(alpha / 2), sin(alpha / 2))]]
                matrix_close(unitary(u, a), state(r, depth, theta + alpha))
            for c in (.25, .7, 1.):
                ks = [scale(sqrt((1 + 3 * c) / 4), I)]
                ks += [scale(sqrt((1 - c) / 4), p) for p in PAULIS]
                kraus_complete(ks)
                matrix_close(channel(ks, a), state(c * r, c * depth, theta))
                matrix_close(channel(ks, a), add(scale(c, a), scale((1 - c) / 2, I)))
                matrix_close(marginal(choi(lambda e: channel(ks, e)), 0), I)
            for eta in (0., .4, 1.):
                ks = [scale(sqrt((1 + eta) / 2), I), scale(sqrt((1 - eta) / 2), Z)]
                kraus_complete(ks)
                rp = sqrt(depth * depth + eta * eta * (r * r - depth * depth))
                matrix_close(channel(ks, a), state(rp, depth, theta))
            for lam in (0., .4, 1.):
                ks = [[[1, 0], [0, sqrt(1 - lam)]], [[0, sqrt(lam)], [0, 0]]]
                kraus_complete(ks)
                xp, yp, zp = bloch(channel(ks, a))
                close(xp, sqrt(1 - lam) * rx)
                close(yp, sqrt(1 - lam) * ry)
                close(zp, (1 - lam) * depth + lam)
                assert zp > 0
            count += 1
    # These exact pure states disprove affinity of both radius and vertical projection.
    plus = [[F(4, 5), F(2, 5)], [F(2, 5), F(1, 5)]]
    minus = unitary(Z, plus)
    mean = scale(F(1, 2), add(plus, minus))
    assert mul(plus, plus) == plus and mul(minus, minus) == minus
    assert mean == [[F(4, 5), 0], [0, F(1, 5)]]
    assert mean != P0  # Vertical projection fixes mean but sends both inputs to P0.
    swap = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]
    assert trace(mul(swap, kron(mean, mean))) == trace(mul(mean, mean)) == F(17, 25)
    # Transposition preserves the chart but fails complete positivity.
    transpose = lambda a: [list(row) for row in zip(*a)]
    j = choi(transpose)
    assert j == swap
    witness = [0, 1, -1, 0]
    assert sum(witness[i] * j[i][k] * witness[k]
               for i in range(4) for k in range(4)) == -2
    return count


def preserves_open_hemisphere(a, b):
    m = sqrt(a[0] ** 2 + a[1] ** 2 + min(a[2], 0) ** 2)
    return b > m or (b == m and a[2] >= 0 and any(a))


def hemisphere_boundary_cases():
    rows = ((0., 0., 0.), (0., 0., 1.), (0., 0., -1.),
            (.3, .4, 0.), (.3, .4, .5), (.3, .4, -.5))
    count = 0
    for a in rows:
        m = sqrt(a[0] ** 2 + a[1] ** 2 + min(a[2], 0) ** 2)
        expected_at_equality = a[2] >= 0 and any(a)
        assert preserves_open_hemisphere(a, m) == expected_at_equality
        assert preserves_open_hemisphere(a, m + .01)
        assert not preserves_open_hemisphere(a, m - .01)
        if a[2] < 0:
            witness = tuple(-x / sqrt(sum(y * y for y in a)) for x in a)
            assert witness[2] > 0
        elif a[0] or a[1]:
            norm = sqrt(a[0] ** 2 + a[1] ** 2)
            witness = (-a[0] / norm, -a[1] / norm, 0.)
        else:
            witness = (0., 0., 0.)
        close(sum(x * y for x, y in zip(a, witness)), -m)
        for b in (m, m + .01):
            if not preserves_open_hemisphere(a, b):
                continue
            for depth in (.0001, .1, .5, 1.):
                for angle in range(24):
                    t = sqrt(1 - depth * depth)
                    v = (t * cos(angle), t * sin(angle), depth)
                    assert b + sum(x * y for x, y in zip(a, v)) > 0
        count += 1
    # Valid full-qubit channels can still fail the chart's strict boundary rule.
    assert not preserves_open_hemisphere((0, 0, 0), 0)  # Complete depolarization.
    assert not preserves_open_hemisphere((0, 0, -1), 0)  # Pauli-X rotation.
    assert not preserves_open_hemisphere((1, 0, 0), 0)  # Hadamard rotation.
    assert bloch(P1)[2] == -1  # Conditional Z measurement leaves the chart.
    assert bloch(scale(F(1, 2), add(I, X)))[2] == 0  # Conditional X measurement.
    return count


def composite_states():
    tau = [[F(4, 5), 0], [0, F(1, 5)]]
    independent = kron(tau, tau)
    classical = [[0] * 4 for _ in range(4)]
    classical[0][0], classical[3][3] = F(4, 5), F(1, 5)
    entangled = [row[:] for row in classical]
    entangled[0][3] = entangled[3][0] = F(2, 5)
    for a in (independent, classical, entangled):
        assert trace(a) == 1
        assert marginal(a, 0) == marginal(a, 1) == tau
    assert mul(entangled, entangled) == entangled
    for a, zz, xx in ((independent, F(9, 25), 0), (classical, 1, 0),
                      (entangled, 1, F(4, 5))):
        assert trace(mul(a, kron(Z, Z))) == zz
        assert trace(mul(a, kron(X, X))) == xx
    pt = partial_transpose_b(entangled)
    witness = [0, 1, -1, 0]
    assert [sum(pt[i][j] * witness[j] for j in range(4)) for i in range(4)] == [
        -F(2, 5) * x for x in witness]
    assert channel([kron(p, q) for p in (P0, P1) for q in (P0, P1)], entangled) == classical

    cz = [[int(i == j) * (-1 if i == 3 else 1) for j in range(4)] for i in range(4)]
    for local_z in (kron(Z, I), kron(I, Z)):
        assert unitary(cz, local_z) == local_z
    vin = [F(4, 5), F(2, 5), F(2, 5), F(1, 5)]
    vout = [F(4, 5), F(2, 5), F(2, 5), -F(1, 5)]
    assert sum(x * x for x in vin) == sum(x * x for x in vout) == 1
    assert vout[0] * vout[3] - vout[1] * vout[2] == -F(8, 25)
    joint = unitary(cz, outer(vin))
    assert joint == outer(vout)
    assert mul(joint, joint) == joint
    expected = [[F(4, 5), F(6, 25)], [F(6, 25), F(1, 5)]]
    for keep in (0, 1):
        local = marginal(joint, keep)
        assert local == expected
        assert trace(mul(local, local)) == F(497, 625)
        close(bloch(local)[0], F(12, 25))
        assert trace(mul(local, Z)) == F(3, 5)
        matrix_close(local, state(sqrt(369) / 25, 3 / 5, 0))
    return {"same_marginal_examples": 3, "entangled_examples": 2}


if __name__ == "__main__":
    print("PASS:", {"chart_cases": observables_and_operations(),
                    "hemisphere_rows": hemisphere_boundary_cases(),
                    **composite_states()})

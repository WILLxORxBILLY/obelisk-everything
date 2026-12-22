"""Stdlib checks for geometric-dynamics-investigation.md §14.

Exact rational masses; floating logarithms and complex amplitudes with explicit
tolerance. This exercises the encoding, not acquisition from empirical data.
"""

from fractions import Fraction as F
from math import cos, log2, sin, sqrt

from check_cell_quantum_structure import (
    I, add, bloch, close, matrix_close, mul, scale, state, trace,
)


def entropy(ps):
    return -sum(float(p) * log2(float(p)) for p in ps if p)


def binary_entropy(p):
    return entropy((p, 1 - p))


def kl(p, q):
    assert all(y > 0 for y in q)
    return sum(float(x) * log2(float(x / y)) for x, y in zip(p, q) if x)


def encode(a, b, theta=0.):
    assert a >= 0 and b >= 0 and a + b <= 1
    if a + b == 0:
        return None
    r, depth = a + b, abs(a - b)
    orientation = 1 if a >= b else -1
    offdiag = sqrt(float(a * b)) * complex(cos(theta), -sin(theta))
    rho = [[(1 + depth) / 2, offdiag],
           [offdiag.conjugate(), (1 - depth) / 2]]
    return r, depth, orientation, rho


def build_tree(p, path=()):
    if len(p) == 1:
        return {}
    mid = len(p) // 2
    a, b = sum(p[:mid]), sum(p[mid:])
    result = {path: encode(a, b)}
    result.update(build_tree(p[:mid], path + (0,)))
    result.update(build_tree(p[mid:], path + (1,)))
    return result


def decoded_leaves(nodes, path=(), mass=F(1)):
    if path not in nodes:
        return [mass]
    fold = nodes[path]
    if fold is None:
        left = right = F(0)
    else:
        r, depth, orientation, _ = fold
        left = mass * (r + orientation * depth) / (2 * r)
        right = mass - left
    return (decoded_leaves(nodes, path + (0,), left)
            + decoded_leaves(nodes, path + (1,), right))


def conditional(fold):
    r, depth, orientation, _ = fold
    return (r + orientation * depth) / (2 * r)


def elementary_checks():
    count = 0
    for a, b in ((F(2, 5), F(1, 5)), (F(1, 5), F(2, 5)),
                 (F(1, 4), F(1, 4)), (F(0), F(2, 5)),
                 (F(1), F(0)), (F(1, 2), F(1, 2)),
                 (F(1, 1000), F(3, 1000))):
        for theta in (0., .7, 2.):
            r, depth, orient, rho = encode(a, b, theta)
            assert (r + orient * depth) / 2 == a
            assert (r - orient * depth) / 2 == b
            close(trace(rho), 1)
            close(rho[0][0] * rho[1][1] - abs(rho[0][1]) ** 2,
                  (1 - r * r) / 4)
            close(sum(x * x for x in bloch(rho)), r * r)
            assert (1 - r) / 2 >= 0
            p = (1 + depth / r) / 2
            close(binary_entropy(p), binary_entropy(a / r))
            offdiag = sqrt(float(p * (1 - p))) * complex(cos(theta), -sin(theta))
            pure = [[p, offdiag], [offdiag.conjugate(), 1 - p]]
            matrix_close(mul(pure, pure), pure)
            matrix_close(rho, add(scale(r, pure), scale((1 - r) / 2, I)))
            if depth:
                matrix_close(rho, state(float(r), float(depth), theta))
            count += 1
    assert encode(F(0), F(0)) is None
    return count


def tree_checks():
    laws = [(F(2, 5), F(1, 5), F(3, 10), F(1, 10)),
            (F(1, 4),) * 4,
            (F(0), F(0), F(1, 3), F(2, 3)),
            (F(1, 10), F(2, 10), F(3, 10), F(1, 10), F(3, 10))]
    for p in laws:
        q = (F(1, len(p)),) * len(p)
        nodes, references = build_tree(p), build_tree(q)
        assert decoded_leaves(nodes) == list(p)
        local_entropy = sum(float(fold[0]) * binary_entropy(conditional(fold))
                            for fold in nodes.values() if fold is not None)
        local_kl = 0.
        for path, fold in nodes.items():
            if fold is None:
                continue
            alpha, beta = conditional(fold), conditional(references[path])
            local_kl += float(fold[0]) * kl((alpha, 1 - alpha), (beta, 1 - beta))
        close(local_entropy, entropy(p))
        close(local_kl, kl(p, q))
        # Prune at the two children of the root.
        mid = len(p) // 2
        pblocks, qblocks = (p[:mid], p[mid:]), (q[:mid], q[mid:])
        pm, qm = tuple(map(sum, pblocks)), tuple(map(sum, qblocks))
        conditional_h = conditional_kl = 0.
        for ps, qs, mass, refmass in zip(pblocks, qblocks, pm, qm):
            if not mass:
                continue
            pp, qq = [x / mass for x in ps], [x / refmass for x in qs]
            conditional_h += float(mass) * entropy(pp)
            conditional_kl += float(mass) * kl(pp, qq)
        close(entropy(p) - entropy(pm), conditional_h)
        close(kl(p, q) - kl(pm, qm), conditional_kl)
    p = laws[0]
    close(entropy(p), 1.8464393446710154)
    close(entropy(p) - binary_entropy(F(3, 5)), .8754887502163468)
    # Same root qubit, different child laws and Shannon entropies.
    other = (F(1, 2), F(1, 10), F(1, 5), F(1, 5))
    matrix_close(build_tree(p)[()][3], build_tree(other)[()][3])
    assert abs(entropy(p) - entropy(other)) > .01
    return len(laws)


def quantum_entropy(rho):
    radius = min(1., sqrt(sum(x * x for x in bloch(rho))))
    return binary_entropy((1 + radius) / 2)


def grain_fold(pairs):
    a = sum(x for x, _, _ in pairs)
    b = sum(y for _, y, _ in pairs)
    c = sum(sqrt(float(x * y)) * complex(cos(phi), -sin(phi))
            for x, y, phi in pairs)
    mass = a + b
    assert mass > 0
    assert abs(c) ** 2 <= float(a * b) + 1e-12
    return mass, [[a / mass, c / mass], [c.conjugate() / mass, b / mass]]


def field_grain_checks():
    from math import pi
    # Each microscopic y pair is a half-density amplitude pair; bins sum outer products.
    pairs = [(F(2, 5), F(1, 10), 0.), (F(2, 5), F(1, 10), pi)]
    grains = [grain_fold([pair]) for pair in pairs]
    mass, merged = grain_fold(pairs)
    assert mass == 1
    mean = [[0, 0], [0, 0]]
    for weight, rho in grains:
        mean = add(mean, scale(weight, rho))
        close(trace(rho), 1)
        close(quantum_entropy(rho), 0)
    matrix_close(merged, mean)
    matrix_close(merged, [[F(4, 5), 0], [0, F(1, 5)]])
    close(quantum_entropy(merged), binary_entropy(F(4, 5)))
    weights = [m for m, _ in grains]
    joint_classical = [v for a, b, _ in pairs for v in (a, b)]
    shannon = entropy(weights) + sum(float(m) * binary_entropy(rho[0][0])
                                     for m, rho in grains)
    close(shannon, entropy(joint_classical))
    cq_entropy = entropy(weights) + sum(float(m) * quantum_entropy(rho)
                                        for m, rho in grains)
    close(cq_entropy, 1)
    close(shannon - cq_entropy, binary_entropy(F(4, 5)))
    # Differing branch ratios also make a within-grain trace mixed, even at fixed phase.
    _, variable = grain_fold([(F(9, 20), F(1, 20), 0.),
                              (F(1, 20), F(9, 20), 0.)])
    close(variable[0][1], .3)
    close(quantum_entropy(variable), binary_entropy(.8))
    assert quantum_entropy(variable) > 0
    return 2


if __name__ == "__main__":
    print("PASS:", {"elementary_folds": elementary_checks(),
                    "tree_laws": tree_checks(), "field_grain_examples": field_grain_checks()})

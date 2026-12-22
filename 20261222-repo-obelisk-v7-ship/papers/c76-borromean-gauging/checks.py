#!/usr/bin/env python3
"""Exact certificates for the Q8 x C2 gauging article. Standard library only."""

from fractions import Fraction
from itertools import product


def umul(u, v):
    table = {(0, t): (0, t) for t in range(4)}
    table.update({(t, 0): (0, t) for t in range(4)})
    table.update({
        (1, 1): (1, 0), (2, 2): (1, 0), (3, 3): (1, 0),
        (1, 2): (0, 3), (2, 3): (0, 1), (3, 1): (0, 2),
        (2, 1): (1, 3), (3, 2): (1, 1), (1, 3): (1, 2),
    })
    return table[(u, v)]


def qmul(a, b):
    sign, unit = umul(a % 4, b % 4)
    return (((a // 4 + b // 4 + sign) % 2) * 4 + unit) % 8


def gmul(g, h):
    return 8 * (((g // 8) + (h // 8)) % 2) + qmul(g % 8, h % 8)


def xbit(q):
    return 1 if q % 4 in (1, 3) else 0


def ybit(q):
    return 1 if q % 4 in (2, 3) else 0


def abit(g):
    return g // 8


def om(g, h, k, l):
    return xbit(g % 8) * xbit(h % 8) * ybit(k % 8) * abit(l)


def omega(g, h, k, l):
    return Fraction(om(g, h, k, l), 2)


def cob3(eta, g, h, k, l):
    return (eta(h, k, l) - eta(gmul(g, h), k, l) + eta(g, gmul(h, k), l)
            - eta(g, h, gmul(k, l)) + eta(g, h, k))


MASKS = [1, 17, 257, 4097, 51, 85, 153, 4369, 8721, 17425, 34833,
         255, 43605, 52275, 26265, 13107, 21845, 39321]
GRAPH_MASK = [
    0x0,
    0x6010dcac0000f64ee2e808c07a00f65ee24468c0a600bacacccc76060000e626ec327e0262001ede8c424afabe00f0e4e288a2b66a000000000000000000,
    0x5c025050104e00aafcaaeaf6da3a00560042c02010e4009c9212009c9212004e3cfcfab4da1a00c21c02aebcd41a00405c720cfa8018000000000000000000,
    0x285c000684807600080036302e301000ccaaf68afafa1a0018303e0018303e00b8205060729a4000f648f0fc1cb41a00086870a87ab072000000000000000000,
]


def support(mask):
    return {i for i in range(16) if mask & (1 << i)}


def is_subgroup(members):
    return 0 in members and all(gmul(a, b) in members for a in members for b in members)


def chi(c, q):
    if c == 0:
        return 0
    if c == 1:
        return xbit(q)
    if c == 2:
        return ybit(q)
    return (xbit(q) + ybit(q)) % 2


def emb(c, q):
    return 8 * chi(c, q) + q


def base(i, a, b, c):
    return (GRAPH_MASK[i] >> (64 * a + 8 * b + c)) & 1


def check_cocycle():
    for vals in product(range(16), repeat=5):
        g, h, k, l, m = vals
        total = (om(h, k, l, m) + om(gmul(g, h), k, l, m) + om(g, gmul(h, k), l, m)
                 + om(g, h, gmul(k, l), m) + om(g, h, k, gmul(l, m)) + om(g, h, k, l))
        assert total % 2 == 0
    print("PASS cocycle: the six-term sum is even on all 16^5 tuples")


def check_pairing():
    cyc = [(-1, 0, 0, 2), (-1, 1, 0, 0), (-1, 1, 1, 2), (1, 1, 2, 1),
           (-1, 1, 2, 2), (-1, 1, 3, 2), (-1, 1, 4, 2), (-1, 1, 5, 2),
           (-1, 1, 6, 2), (1, 2, 1, 2), (1, 2, 3, 1)]
    chain = []
    for coeff, g, h, k in cyc:
        chain.extend([(-coeff, 8, g, h, k), (coeff, g, 8, h, k),
                      (-coeff, g, h, 8, k), (coeff, g, h, k, 8)])
    assert len(chain) == 44
    pair = sum(Fraction(s) * omega(a, b, c, d) for s, a, b, c, d in chain)
    assert pair == Fraction(-3, 2)
    nonzero = [t for t in chain if omega(*t[1:])]
    assert len(nonzero) == 3
    assert all(s * omega(a, b, c, d) == Fraction(-1, 2) for s, a, b, c, d in nonzero)
    residue = {}
    for s, a, b, c, d in chain:
        faces = [(s, b, c, d), (-s, gmul(a, b), c, d), (s, a, gmul(b, c), d),
                 (-s, a, b, gmul(c, d)), (s, a, b, c)]
        for coeff, u, v, w in faces:
            residue[(u, v, w)] = residue.get((u, v, w), 0) + coeff
    assert all(value == 0 for value in residue.values())
    residue3 = {}
    for coeff, g, h, k in cyc:
        for face, u, v in (
            (coeff, h, k),
            (-coeff, qmul(g, h), k),
            (coeff, g, qmul(h, k)),
            (-coeff, g, h),
        ):
            residue3[(u, v)] = residue3.get((u, v), 0) + face
    assert all(value == 0 for value in residue3.values())
    slant_pair = sum(Fraction(coeff) * slant(8, g, h, k) for coeff, g, h, k in cyc)
    assert slant_pair == Fraction(3, 2)
    print("PASS class: closed 44-chain pairs to -3/2, from three terms of -1/2")


def check_subgroups():
    rows = [support(mask) for mask in MASKS]
    assert len(rows) == 18
    assert all(is_subgroup(row) and len(row) < 16 for row in rows)
    assert len({frozenset(row) for row in rows}) == 18
    found = []
    for mask in range(1 << 16):
        if mask & 1 == 0:
            continue
        members = support(mask)
        if is_subgroup(members):
            found.append(frozenset(members))
    proper = [row for row in found if len(row) < 16]
    assert len(found) == 19 and len(proper) == 18
    assert {frozenset(row) for row in rows} == set(proper)
    sizes = [len(row) for row in rows]
    assert sizes[:11] == [1, 2, 2, 2, 4, 4, 4, 4, 4, 4, 4]
    assert sizes[11:] == [8] * 7
    print("PASS census: exactly 18 proper subgroups, matching the mask list")


def axis(kind):
    allowed = {0: (0, 1), 1: (0, 2), 2: (0, 3)}[kind]
    return {g for g in range(16) if (g % 8) % 4 in allowed}


def check_blind():
    assert all(om(g, h, k, l) == 0 for g, h, k, l in product(axis(0), repeat=4))
    assert all(om(g, h, k, l) == 0 for g, h, k, l in product(axis(1), repeat=4))

    def ek(g, h, k):
        return ((g % 8) // 4) * xbit(h % 8) * abit(k)

    for vals in product(axis(2), repeat=4):
        g, h, k, l = vals
        total = (om(g, h, k, l) + ek(h, k, l) + ek(gmul(g, h), k, l)
                 + ek(g, gmul(h, k), l) + ek(g, h, gmul(k, l)) + ek(g, h, k))
        assert total % 2 == 0
    for i, a, b, c, d in product(range(4), range(8), range(8), range(8), range(8)):
        left = (base(i, b, c, d) + base(i, qmul(a, b), c, d) + base(i, a, qmul(b, c), d)
                + base(i, a, b, qmul(c, d)) + base(i, a, b, c))
        assert left % 2 == om(emb(i, a), emb(i, b), emb(i, c), emb(i, d))
    small = [support(mask) for mask in MASKS[:11]]
    assert all(any(row <= axis(i) for i in range(3)) for row in small)
    print("PASS blind: axes and the four graphs admit explicit trivializations")


def primitive(g, h, a):
    return Fraction((ybit(g % 8) * abit(h) - ybit(h % 8) * abit(g)) * xbit(a % 8), 4)


def slant(g, a, b, c):
    return (omega(g, a, b, c) - omega(a, g, b, c)
            + omega(a, b, g, c) - omega(a, b, c, g))


def two(g, h, a, b):
    return slant(g, h, a, b) - slant(g, a, h, b) + slant(g, a, b, h)


def check_slants():
    commuting = [(g, h) for g, h in product(range(16), repeat=2) if gmul(g, h) == gmul(h, g)]
    assert len(commuting) == 160
    for g, h, a, b in product(range(16), repeat=4):
        delta = primitive(g, h, b) - primitive(g, h, gmul(a, b)) + primitive(g, h, a)
        assert two(g, h, a, b) == delta
    print("PASS slants: 160 commuting pairs, and every double slant is the stated coboundary")


def check_gauge():
    cyc = [(-1, 0, 0, 2), (-1, 1, 0, 0), (-1, 1, 1, 2), (1, 1, 2, 1),
           (-1, 1, 2, 2), (-1, 1, 3, 2), (-1, 1, 4, 2), (-1, 1, 5, 2),
           (-1, 1, 6, 2), (1, 2, 1, 2), (1, 2, 3, 1)]
    chain = []
    for coeff, g, h, k in cyc:
        chain.extend([(-coeff, 8, g, h, k), (coeff, g, 8, h, k),
                      (-coeff, g, h, 8, k), (coeff, g, h, k, 8)])

    def pairing(func):
        return sum(Fraction(s) * func(a, b, c, d) for s, a, b, c, d in chain)

    for seed in range(8):
        def eta(g, h, k, seed=seed):
            return Fraction(((seed + 1) * (g + 3 * h + 5 * k + g * h)) % 4, 4)
        delta = pairing(lambda g, h, k, l, eta=eta: cob3(eta, g, h, k, l))
        assert delta == int(delta)
    print("PASS gauge: eight 3-cochain coboundaries change the cycle pairing by an integer")


def quarter(flux, group):
    """4 pi_{flux,t}(group), from the cochain formula for pi."""
    return int(4 * primitive(flux, 8, group))


def triple(degrees):
    """4 iota_t omega on the three degrees, reduced modulo 4."""
    return int(4 * slant(8, degrees[0], degrees[1], degrees[2])) % 4


def borromean():
    for flux, group in product(range(8), range(16)):
        assert quarter(flux, group) == xbit(group % 8) * ybit(flux)
    for coords in product(range(8), repeat=3):
        assert triple(coords) == (2 * xbit(coords[0]) * xbit(coords[1]) * ybit(coords[2])) % 4
    table = [[gmul(i, j) for j in range(16)] for i in range(16)]
    inverse = [next(j for j in range(16) if table[i][j] == 0) for i in range(16)]
    adjoint = [[table[table[i][j]][inverse[i]] for j in range(16)] for i in range(16)]
    quaternion = frozenset(range(8))

    def cyclic(g):
        return frozenset([0, g, table[g][g], inverse[g]])

    def bit_x(a):
        return a & 1

    def bit_y(a):
        return (a >> 1) & 1

    def power(a, n):
        t = 0
        for _ in range(n):
            t = table[t][a]
        return t

    def reps(a):
        return (0, min(quaternion - cyclic(a)))

    def degree(line):
        return adjoint[line[2]][line[0]]

    def action(twist, group, line):
        flux, charge, rep = line
        image, exponent = next(
            (t, ell) for t, ell in product(reps(flux), range(4))
            if table[group][rep] == table[t][power(flux, ell)])
        phase = (charge * exponent + twist * quarter(flux, group)) % 4
        return (flux, charge, image), phase

    def crossing(twist, state, slot, inverse_cross, extra):
        left, right = state[slot:slot + 2]
        degrees = tuple(degree(item) for item in state)
        before = (twist * triple(degrees)) % 4 if slot else 0
        if extra is not None and slot:
            before = (before + extra(degrees)) % 4
        if inverse_cross:
            moved, _ = action(twist, inverse[degree(right)], left)
            back, phase = action(twist, degree(right), moved)
            assert back == left
            pair, phase = (right, moved), (-phase) % 4
        else:
            moved, phase = action(twist, degree(left), right)
            pair = (moved, left)
        out = state[:slot] + pair + state[slot + 2:]
        after_degrees = tuple(degree(item) for item in out)
        after = (twist * triple(after_degrees)) % 4 if slot else 0
        if extra is not None and slot:
            after = (after + extra(after_degrees)) % 4
        return out, (before + phase - after) % 4

    def trace(twist, labels, extra=None):
        states = list(product(*[[(flux, charge, rep) for rep in reps(flux)]
                                for flux, charge in labels]))
        rows = []
        word = [(0, False), (1, True)] * 3
        for start in states:
            state = start
            phase = 0
            for slot, inverse_cross in word:
                moved, step = crossing(twist, state, slot, inverse_cross, extra)
                back, reverse = crossing(twist, moved, slot, not inverse_cross, extra)
                assert back == state and (reverse + step) % 4 == 0
                state = moved
                phase = (phase + step) % 4
            rows.append((states.index(state), phase))
        value = sum((1 if phase == 0 else -1 if phase == 2 else 0)
                    for index, (image, phase) in enumerate(rows) if index == image)
        return value, rows

    word_values = []
    for twist in (0, 1):
        labels = [(flux, (-twist * bit_x(flux) * bit_y(flux)) % 4) for flux in (1, 2, 3)]
        value, rows = trace(twist, labels)
        assert len(rows) == 8
        assert all(index == image for index, (image, _) in enumerate(rows))
        assert all(phase == (0 if twist == 0 else 2) for _, phase in rows)
        word_values.append(value)
    assert word_values == [8, -8]
    for seed in range(6):
        def extra(degrees, seed=seed):
            a, b, c = degrees
            beta = lambda u, v: ((seed + 1) * (3 * u + 5 * v + u * v)) % 4
            return (beta(b, c) - beta(qmul(a, b), c) + beta(a, qmul(b, c)) - beta(a, b)) % 4
        gauged = []
        for twist in (0, 1):
            labels = [(flux, (-twist * (flux & 1) * ((flux >> 1) & 1)) % 4) for flux in (1, 2, 3)]
            gauged.append(trace(twist, labels, extra)[0])
        assert gauged == [8, -8]
    print("PASS borromean: spin-+1 trace is +8 untwisted and -8 twisted, gauge invariant")


def main():
    check_cocycle()
    check_pairing()
    check_subgroups()
    check_blind()
    check_slants()
    check_gauge()
    borromean()


if __name__ == "__main__":
    main()

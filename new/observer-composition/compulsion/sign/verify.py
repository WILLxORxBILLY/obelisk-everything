"""Signed historical collisions. Standard library. Run with python3 -B verify.py."""
from collections import Counter
from itertools import combinations, permutations
from functools import lru_cache

E = (22, 41, 73, 134, 97, 146, 148, 104)
U = (230, 217, 185, 118, 110, 157, 155, 103)
d = ((0, 1), (1, 2))
r = ((0, 2), (1, 2), (0, 1))
v = ((0, 2, 1), *r[1:])     # 1 in position 3 means inverse actor
a = ((0, 2),) * 3 + r[1:]
v_all = (*v[:2], (0, 2), (0, 1))
a_all = (*a[:4], (0, 2), (0, 1))
live = ((2, 3), *d, (2, 3), (1, 3))


def linear(rows):
    table = [0]
    for row in rows:
        table += [x ^ row for x in table]
    return table


class Lift:
    def __init__(self, rows):
        self.n = n = len(rows)
        self.S = 1 << n
        self.mask = self.S - 1
        self.init = tuple(1 << i for i in range(n))
        self.poles = linear(rows)
        self.swap = linear([(1 << i) | (rows[i] & ((1 << i) - 1)) for i in range(n)])
        self.edges = tuple(permutations(range(n), 2))
        assert all(self.B(x, y) == self.B(y, x) for x, y in self.edges_as_grades())
        assert all(self.mul(x, x) == self.S and not self.B(x, x) for x in self.init)

    def edges_as_grades(self):
        return permutations(self.init, 2)

    def B(self, x, y):
        return (self.poles[x & self.mask] & y).bit_count() % 2

    def mul(self, x, y):
        # Words in strictly ascending generator order, including a central sign bit.
        return x ^ y ^ (self.S * ((self.swap[x & self.mask] & y).bit_count() % 2))

    def step(self, g, i, j, inverse=0):
        if not self.B(g[i], g[j]):
            return g
        z = self.mul(g[j], g[i] ^ (inverse * self.S))
        return g[:j] + (z,) + g[j+1:]

    def run(self, g, path, require_hits=False):
        for item in path:
            h = self.step(g, *item)
            if require_hits:
                assert h != g
            g = h
        return g

    def signs(self, v, bits):
        return tuple(x ^ (self.S if bits >> i & 1 else 0) for i, x in enumerate(v))

    def direct_occurrence(self, word):
        # Actual signed value y*x used on original signed z.
        g = self.init
        actor = self.mul(g[1], g[0])
        for e in word:
            if g[e[0]] == actor and g[e[1]] == self.init[2]:
                return True
            g = self.step(g, *e)
        return False

    def uses_xy(self, word):
        g = self.init
        for e in word:
            if g[e[0]] & self.mask == 3:
                return True
            g = self.step(g, *e)
        return False

    def equal_words(self, limit, inverse=False):
        """All effective paths to d. Later calls can change at most one slot each."""
        target = self.run(self.init, d, True)
        menu = self.edges + (tuple((i, j, 1) for i, j in self.edges) if inverse else ())

        @lru_cache(None)
        def visit(g, left):
            if sum(x != y for x, y in zip(g, target)) > left:
                return ()
            if not left:
                return ((),)
            words = []
            for edge in menu:
                h = self.step(g, *edge)
                if g != h:
                    for suffix in visit(h, left - 1):
                        words.append((edge,) + suffix)
            return tuple(words)
        result = [visit(self.init, i) for i in range(limit + 1)]
        visit.cache_clear()
        return result

    def check_bounds(self):
        start = self.init
        g = self.run(start, d, True)
        assert self.run(start, r, True) == self.signs(g, 4)
        assert self.run(start, v, True) == self.run(start, a, True) == g
        assert self.run(start, v_all) == self.run(start, a_all) == g
        prep = self.run(start, d[:1], True)
        goal = self.run(prep, d)
        p = self.equal_words(5)
        assert p[:5] == [(), (), (d,), (), ()]
        false = [w for w in p[5] if not self.direct_occurrence(w)]
        assert a in false
        assert all(not self.uses_xy(w) and self.run(prep, w) != goal for w in false)
        pi = self.equal_words(3, inverse=True)
        assert pi[:3] == [(), (), (d,)]
        assert v in pi[3]
        assert all(not self.uses_xy(w) and self.run(prep, w) != goal for w in pi[3])
        return len(p[5]), len(false), len(pi[3])

    def verify_sign_action(self, path):
        f = self.run(self.init, path)
        for bits in range(self.S):
            expected = sum(((x & bits).bit_count() % 2) << i for i, x in enumerate(f))
            assert self.signs(f, expected) == self.run(self.signs(self.init, bits), path)
        for bits in range(self.S):
            h = f
            for j in range(self.n):
                if bits >> j & 1:
                    i = next(i for i in range(self.n) if self.B(h[i], h[j]))
                    h = self.run(h, [(i, j)] * 2, True)
            assert h == self.signs(f, bits)


def matrix(n, edges, bits, base=None):
    rows = list(base or (0,) * n)
    for i, (j, k) in enumerate(edges):
        if bits >> i & 1:
            rows[j] |= 1 << k
            rows[k] |= 1 << j
    return rows


def main():
    # All possible three-root tables. Central signs are included in each test.
    for b in range(8):
        C = Lift(matrix(3, combinations(range(3), 2), b))
        for signs in range(8):
            start = C.signs(C.init, signs)
            assert C.run(start, d) == C.run(start, a_all) == C.run(start, v_all)
    print('Total-action identities: 8 alternating triples x 8 sign choices.')
    # Unused extra roots can have arbitrary pairings, including all zeros.
    edges = [e for e in combinations(range(5), 2) if e[1] >= 3]
    tally = Counter()
    for m in range(1 << len(edges)):
        C = Lift(matrix(5, edges, m, (6, 1, 1, 0, 0)))
        tally[C.check_bounds()] += 1
    totals = [sum(k[i]*v for k, v in tally.items()) for i in range(3)]
    print('Five-root tables:', sum(tally.values()), 'effective 5-hit words, omitting words, 3-hit inverse-enabled words:', totals)
    assert totals[:2] == [1920, 1152]
    for name, G, k in [('E', E, 4), ('U', U, 7)]:
        C = Lift(G)
        vals = C.check_bounds()
        assert vals[:2] == ((32, 24) if name == 'E' else (30, 14))
        avoid = ((0, 2), (1, 2), (k, 2), (0, 1), (k, 2))
        assert C.run(C.init, live, True) == C.run(C.init, avoid, True) == C.run(C.init, d, True)
        assert not C.uses_xy(avoid) and C.direct_occurrence(live)
        for p in [d, r, live, avoid]:
            C.verify_sign_action(p)
        print(name, 'five-hit words, omitting, three-hit inverse-enabled:', vals)
        print(name, 'all 256 independent initial sign changes and all 256 terminal repairs verified on 4 routes')
    print('All signed checks passed.')


if __name__ == '__main__':
    main()
